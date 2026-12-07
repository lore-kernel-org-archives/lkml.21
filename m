Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=4Myn8duwnBzazH7Swsy4dDyM1p+DumYeo4RH4b7KDTgmnlxAQZsQBnl7Vhjx0MkBiE2K
	 kPNmKGTfjIHFuTNboritqn8V8JIBXYA1yqsjgwKqwxXRCGUnqlJ3sUjQhzhLkcKYkSHbD
	 QJ+M0YSIgW41PruTYjodqDw5FLM2C8JeTeJAxJyrB6EwhAeEZFAN3hRGg6k05SNG8mPSe
	 axfVoPrnuyISPDdhD3ewxQ/7ZdqwtSuTjCi5hT1jKW069J6dVpM7FKQNbNjA8UNWUk1qK
	 VVkukL4w2zNZZDKH1knK/GRsRjAJ+1lhT6SOHNVdOF0S9TSrlJp1feV7PQUXi4GlCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=5t0CpNVnbGJOCV1pRKHYdUAbt8++/+YPdxj0uiFNIARSw5SGNSgq5NcrYHcTALNH8Eeh
	 +9WpAbs4JKllQ8L4HiNZn2xtGr39Ma64FjIUX9qAgnOO89eIOwCPedI0LE9VcoMXimV9+
	 gsxwYvtKgMYhRGFgB5TPZvG10zIVQDacqagUg/C4vKp81InHTtX0sirscsJEyva/+gbVe
	 5T17AJkp1sboD2V/tO4kHXxUTmGs0/fDD8UJAckT0HDbXH/lYp/rbWH47zPFdeEDMHiqi
	 TxMHmqDjH7+w85+N3aSBJK+hVuWk8tJHaYhtpI2pQOHGF3XqnQXz4/mjjH0wkt1D5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EE5606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EE5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921cf98f9e4so18801136d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=11my9ok/XzTWRhhuFLdKO8NXuLpEm66FkzUkxwODv+VFjsqFfvPhKP17zubsNMfyqY
         H2iXkSPdhJ1tVgyd71tPejyHgcd0Kx1r1z5EuxaHnif6Na2tfu66kByFfSCHimUnhIP1
         yR2cn63WSgNWtCx/2NCxDCyeqoAlWdJstjkkddrjha4XKvV13SUlTEGwrFnNj/bA/10Y
         M/CtVyNYJZme1Ks+WVIFC8fiddoyNevdnUFyPDQHyPnWWy8OXWGi1sTL22OWH8JB4PlK
         u3NCLKcJHO3D2kxVbstxvHYsCRvV25+pHM0MVI+IgdctUbN2S8aVSnSSop4utWcX2AMm
         x3eg==
X-Forwarded-Encrypted: i=1; AL+hErHMB6FbIUn46VKyKM5vXJJsvlrCYQzM/nQrNSocLpuW2yFMfIsoPgbzHOXzaGXP1X5dIM5ff+mz7TxnKtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6mE/IiUPS5CAa2NsA+/vPJwvXq0DdrVEhLhRFMq1LbVN2KSEz
	FPcPgKh+OOohVIoIm+t9fOAEDFs00NJ1SSv/wN9gBhRhwERg2nn4LO1pg0QRwqggX64=
X-Gm-Gg: AZFdTZcflf23QYODG+7YPtq7+tjyVlD5CML3A2KNsd4fgG4HBPK9hJYK0YEN4sa6XWE
	pLDW3J2oOwBbxsCYWpF35IxDULG92tORL5d+d/eBa5CPivIfeNekKxrlWrJrV+4H343OF8kTd1c
	OsF69S0oz0tl2rpDVACWdL7qh3WvkAFFbbicD8fOp5cz4l/kYiybv9B4glL+KN4Hw8NdRqEzim7
	6M+4o0nWL6QO1fV5KDvIW9r1pmYLPWoX0BmLBcpy4nX9IVajdMzXvBvQ3Jj3durM7GbNvdgEMeu
	5BSTw7yLs3rWrR08gxNIqBRjJacrQaGw1dz7+wRWnMOWqC4v9bA3vUxIRYTGsQDWtKNwHSqZdNB
	kUFdhwLZulDEv9sBvKuullY2K+CzvXLYbfa+lKYweE49kzb3rIi8l6BtQQJjeJc7hU6TgsBBeVU
	dm15natKuGZNmN3uM5g9WyhaBn0za4+LBCw0QgzhAHbsYir9DSIKBMBwgxavr3ocsKGhCU7kZ6N
	subj+1kC+eT0GZ7znPlakxZJ8TuU68rnUtaDOLJZXjlhYvRKqk63GCXju7olgl5Fe16GE4Xojxc
	g03huilBRhUsMwyDgFrQwz2ILQ/spUWT+iJ6NscosS83BK0CMLVQSNG0Qjvaj3NopDBBwNvcyCu
	yck1OlICv2vjGAssp+dE4Watb0BuZCpU=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
