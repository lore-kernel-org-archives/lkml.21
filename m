Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=MOIL72o57QYf4piw1/Pu3msq8EFNJeyNhNTdH8xHetUAN563H5ywwR7R4Hkxxba8SiwN
	 5yhOgJvuHUTcngjcJCzGdV2iox6sJWWqhA7VbHnpWtol+QWhnzZ3mbtsZMPh4jzxOXCYZ
	 F4H4tXP3sohOloDpcH3FfM294yclaq+hhndFUNPM38QOpnBuyWYBeergqE/R+hoOeES44
	 Q7Jj0BoxSvc39cxA5zEdhnhYKWO7pUlWxY+nlWzX2x4/LsRosVpxOXprZ83jwoCHpkfVw
	 O/mhbRm7L0QwYse24apZbwKxxoaKHpW092j1gryaOXabhrqp58ZSJfYNxHajhztdHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
	b=dMkC6BcbT4B6g6V88J1jq1sJvKMv1uvxo34RlF93nN6vITl0kczafpKHsh4mCpzRu8XS
	 +I6Lmjn/ByDTiIDFp87m068HdEtvP72Gx1ixqI55n4wCatgLi35LjJxGAmoG9lF+ioxJ8
	 qlsMNi1UNLMKdIjrzgkeJc7i9arsggqLatpfUXz80MVR7DD9xvMUQv2x5cbCW5mivCPu6
	 qBLtWl+llMf+c7Ph+bS7O/P/59nuvr93Qc792j21n1dvpl+SPfdKs0eF27ziHrj9ia+IS
	 DyrNZoPIMrDtY/QfLkBllNJBysDsnJN0LWBp3q+Q7gmemJbE08cAkBMFnZfhx5CF0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA0F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681e81eb8d5so151304d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883316; x=1798488116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=gJtfVPflzsxzv6hGoaneeS86+zAmAoVIyXExKP69qNM7Dm5pPhW+vXATpG0lB15xco
         MWA8hqhtHx12vlTLoqpBUDeBSnGBvdzYAyTf5mF8iEWNoO4N79GcC2/7+bbTLG6Ygk+D
         VXyHdHxMmcRTAXDsbH3/qeu3LMG7IyoXpnuVzVsRWsitkowsvnScko3dRwBiTCzy8v/6
         xfBh8J2oGxGTLfqAnXK1Dio8KQzH/FYLp8c6lpgeB1Qa9WdIuT1RJYHiRBDjyoWfWzLW
         A47d2+PoJ0VQK22w8x5EHNtavEl17U3DxU1L0YPnsIqmTB6iGvRtDOP8BxGiRu6jMUPn
         HbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883316; x=1798488116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=Ahjy8dmNwGPOWKzI9ZWwsMiiwNrUk4MzEg0doMsrMCT9cqCsOAVO9jRltC8rsIvyg8
         43qn6svwWCynbD6rgw3bv9u6MRDth+fzW5lPr1fWyzxPWck+X1Ob6wTSL4RjUmYGWiOE
         Pi6NH4qByoZqPy0IEyFQSVkjWw/5eHbOaLDHsashOyzEgQg2SaEA78q2xtrLioZ2ciFh
         4iI9eM32ThDPvpJbp87MwaWdJgArum2a3CcP2ArbINwI/7Urik795Yu+0LZvzgFmJIYI
         OU8W2789WdZp6jSi4q7v5T5MvoYSemzitDKvyLhGwXpS4EOJ1sDgh3qhTgQvjIrtjBti
         d1nA==
X-Forwarded-Encrypted: i=1; AL+hErEnlhmg1OrYwrKklGMLv/y2aaw9HvyCTQDC6jNGKCAQzSQaDqBXnGmeU1tyX4uv4gEzI8ObyGVr77I01ds=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD/qyXVvm8cAO+aIy5ii/VKNMuniXpTK7+tpL4TLnL96EvjwSt
	UNoHWaqYmyAS5wK6VkU9XtCYo6FsbKE2ycpptxswdL3owi+dmfHT1Bl5eClzGX0PdC0=
X-Gm-Gg: AZFdTZenkMFgva7bokqHnwRFI6hHj/cznfd8clcJEX+UvvJuyd5sSjKQreLj7bOEE4S
	sCc+s+R4AjvbDjUgKxonHLegLkLBEWoAEW0ZhT+w7mpB8r8Ssu1O8/BJl31JFVd15W3D+tA32Sn
	Hwu2u5i/L+dD7bXQRRJVDaHVeyS96Ne8h6CQ79d1t0FO7sYSBT253guiYxDej8uK5rLmWB6axB/
	NzTkxogYcJIyWz/m8lyPyY8DGekjGHnXg5XG9BUwIio8ZWB8IHTzNlaD+T8NvQjEWEMhdTpPRaE
	Tm3GuaRrwr2Kybm1lhLWtSEpSgbJLK3w47wBGseYXfy9MK5Pf91S4RXp0WRqq/mYZ2tT4PJyxph
	1kdr8ToTSyfrPdLjvLSxlce7jyattO0hQoFqKSzFlUp0OtmDEOc4oXgAdd6wnIh5WT4WSMKM0yu
	b444vjU9n2VRyyGkGAw3TvV3W5G7mid+6XN54gkW0WqVGKsHDmAK2VOfYFAHt7zR3QCgAFLQ1LV
	EqxiVVVPFIXFXuS/ndUXrPL3/4kNGOIxtQof3NfFf9sg/d34Ox669OoQZxzM8hAM5tERzQecqy6
	OHgM2W10EX0QTFGIq1VWe8Ub3QtFaKsOcwzI0a3Lzet7XByXFSc28IUKUUmUdzYzkF5fcaPBW58
	pgjPBGUEW2XtoOAqfSWLIrtsIXMK0Q2I=
X-Received: by 2002:a05:690e:1386:b0:681:dc3c:2f24 with SMTP id 956f58d0204a3-681dc3c332cmr2826660d50.45.1797883315826;
        Mon, 21 Dec 2026 12:01:55 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm70373201cf.24.2026.12.21.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:01:54 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjZx-00000001OsM-3mJi;
	Mon, 21 Dec 2026 16:01:53 -0400
Date: Mon, 21 Dec 2026 16:01:53 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261221200153.GH134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
 <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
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
In-Reply-To: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>

On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 07:30, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> > > Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> > > headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> > > as a separate module, sev-tio-host, instead of linking the objects into
> > > ccp. ccp does not know about the TSM anymore.
> > > 
> > > The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> > > snp_free_firmware_page() and sev_get_device() which is exported now.
> > > SEV-TIO commands start with the length of the command buffer, ccp uses it
> > > so it does not have to know the structure of every command.
> > > 
> > > sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> > > KVM calls them as before. The module also tries to create the TSM device
> > > when it is loaded, and destroys it when it is unloaded. The state of the
> > > host TSM is the driver data of the TSM device, the module finds it there,
> > > it does not keep it in a global.
> > 
> > The module init/exit functions seem really weird, can this exist
> > independently of KVM or not? If we have to wait for kvm then kvm
> > should be the only one to init. If we don't then kvm shouldn't be
> > involved..
> 
> The module init/exit for the built-in KVM (which is allowed),
> otherwise not needed. I moved the setup calls to KVM to make the
> cross module calls simpler (like that now dropped
> __sev_do_cmd_locked).

You can't have built in kvm calling a function in a module, so this is
impossible.

> In general we do not init SNP in the PSP until KVM asks for it, and
> TIO is initialized by the same SNP_INIT_EX call. Which would not be
> really needed if we wanted baremetal IDE without SNP but this is
> what it is now.

So what happens if I want to do SPDM but I don't start KVM? I think
that's going to be the expected flow from the initrd?

It sounds backwards to me, you should have the shared cross-functional
SNP parts in their own stuff and TSM can init SNP, or KVM depending on
need.

Jason
