Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643900;
	b=EYdU73n4d+i3xWPn+OFDILiSIEYmPcKNJ61u7C00njmNEHcMb7wEr6n0O0PrXCjlyU3Y
	 qzD+bec5VIkAIEih3KKTAQF3KkkJoS0riBJpyUly92oM5trk9VT0qQkB4zmy2kHyPozx/
	 H7gJXwhtdBqGL3I+wl9U6z7lzuHAuSGioOBBn7FxXNSir/gL+1RiC3HcVKIcMFe81UF+b
	 F5XK+igAK+9QmlUc8+eeuw5ol3eRQ0K/WhXAnpWeER2VbqrTd4R8llv4Ifkeqg30+HuGg
	 NKeUBisu0fPerL3Zzu3znNieT18g7SdTL7lM9W1lLMLsyWvOeVTLKerUk+lk8EGD19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=essNoOzd6gvFeGQRY1kpqsa9OT9+n8H8tHnf7wQxknM=;
	b=ueFaRTdKiyK5dkMrHDzG76XXlaD71whkWYvjnri17UPkSXG/FfYbywrFFlV6i9/yjmEO
	 RmvdbUNgJ+n5JMBViTS/mqMI0S4hbdAxcUoJtc3Va7gbIiWKLToh4RndRcrDx53eztXF/
	 z1WaXGq533sEeCiyYxJSJeNLl/P/ODYcWeZZGBJ1zcSTpZAg6nw/HVaM6WjuQhRVQzyFr
	 8e/cmbgCG12Dxi+7hHalMWe7oiLUrtaCmGuTPwlgKxXoZZNCtuS2DA3yAKtqbAAQKiGYV
	 G6+DjK5evEth7cbF/ITAhv6xSh35MBs4u1TN7mr8OPSGtVkdPgdr4OFyJMYMUxeAuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSMHu+EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DE5F0606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSMHu+EK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F061E1F00936;
	Mon,  7 Dec 2026 11:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643900;
	bh=essNoOzd6gvFeGQRY1kpqsa9OT9+n8H8tHnf7wQxknM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSMHu+EKVkyMuMUI0cI/4kUqgII+GzGynor2qh5A3SLcBv273+yaLq9KWNyv7nb9E
	 DH4spjKbh8htPM8Oc5C/VaQaIcvIgwl43KostszOr/2aL6vkLIkZgFwCaHG0s8UgYU
	 si9nr7IqKSGaP47w15r3GwXmqqT77TUeV/lhFF3Za2EGgpeDLIH3QrpU4PmbqwIFsu
	 LWilJdJ7R638jiZqfiHUWX3+NHYy/7HgYXQtMAu9fEMVOMSLGrMW92zLg51yQAu7dY
	 MHZIqT4iVIBxSetFJGt0ogJCsjsmp5daKGF7ZyTAX1fxoNrcO/aU2zpnDqnFGoIiB+
	 sU9Aa4UsXFUyQ==
Date: Mon, 7 Dec 2026 12:44:56 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: "Kristian Otnes (kotnes)" <kotnes@cisco.com>
Cc: "das@emlogic.no" <das@emlogic.no>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "srini@kernel.org" <srini@kernel.org>
Subject: Re: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Message-ID: <qv5fkvps6gq2vuym6e7ojpdf34ahnieaeqjbdc4twviurkneso@cz2kul4ykwg3>
References: <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112959-enactment-catty-ef3b@gregkh>
 <PH0PR11MB58070C4E47E3E39EC5A341A7C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <PH0PR11MB5807434AA890270601309049C8572@PH0PR11MB5807.namprd11.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PH0PR11MB5807434AA890270601309049C8572@PH0PR11MB5807.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 11:35:26AM +0000, Kristian Otnes (kotnes) wrote:
> Hi Bartosz,
> 
> A gentle ping on the question below. The patch was reviewed before I
> raised it, so I am not sure it has been seen.
> 
> On Sun, 29 Nov 2026 14:11:53 +0000, Kristian Otnes (kotnes) wrote:
> > The driver is based on the principle of retries prior to write or
> > read in case the EEPROM is still busy with a previous write cycle.
> >
> > One possible reason for this behavior is to avoid making the
> > caller wait for the final write cycle. This may have been an
> > intentional latency optimization. The proposed change would
> > keep at24_write() from returning successfully until the final write
> > cycle completes. Is that an acceptable trade-off for the suggested
> > patch?
> >
> > Could this failure instead be addressed in the runtime PM handling?
> > Since it was introduced by later adding runtime PM support, autosuspend
> > could preserve the driver's existing write behavior. For example,
> > the autosuspend delay could be set to at24_write_timeout, with
> > at24_write() using pm_runtime_put_autosuspend(). If this seems
> > preferable, that alternative would require a new patch proposal
> > with additional runtime PM changes to configure and use autosuspend.
> 
> One more observation: the proposed read-back of the last written byte
> does not protect against a forced suspend (e.g. system sleep). If the
> supply is cut while the read-back is polling, the last chunk is still
> lost, although the caller then gets an error instead of a false
> success. I realise this is a narrow case.
> 
> If the read-back is the preferred direction, I will not propose
> anything further. If you would be interested in an autosuspend
> variant that also handles forced suspend, I will prepare it as a
> follow-up against your at24 tree.
>

I find this thread very confusing and the text looks like generated by
an LLM. I don't really have an answer because I don't understand the
problem.

Bart
