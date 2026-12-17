Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=QsxgihIfN+ovIRjwED3gcJYuMbtf7mzXdQwnWUi7/3sHaMWlF30hSZ+uE9/aFKA/nanP
	 QiNOOOMyBFzPZH4Mtlz5zcXzYbXwBlbYzsHIeQOgpeWr3vqtFJC1nkSu75EOyI9U7A15z
	 oknbUsFlTyTCAceZHKiRMKKkQW/ZJYmCWekikjvxI3TY6leFjhjyxdIW0Vhe0Uof4uOCw
	 mi2tdmjw60nRk9YB5tlp+uEmAxYXY05as3Yt0eTuGX69c5i4+ZlmPp5DiYs+arKDNMbbh
	 X6mRlKQKJN0st+hNAtPTMHB7Pm/yTt6KP2tf52Q9qnpyw720zhwbNzczEhyg5kgYq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=q96VexndzpFdL+O66gInRjGNefjIa3haCQBovwA43QXrY/5Qa84lYzyHhXXLw1Dmq5zd
	 irOjHr2Z4fQz4iOzMZkVAmV/hJUz9EuY9ImzTzN/1LRrBztGeTdnUbhBg0Hl13FAGn/+6
	 Pdzc4HPW3zEqSI8YoG4+g0ycb8eKIkPKBfwhnt716QvyN3j+yC+57HSgO7BhgSPDIMyNF
	 3DE4cFXOMMB1XuleyAKS+Tr+9RTH3pFlXVroRmxU54fWodXDzkNIzNyHh/uQP1PAwBbeB
	 vrWFWlgEIojgB3wJgEtov0AEosmaIPcTLM/9WzQqHwQz7BmrDKFezv3paoEVCSivONg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0E1606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0E1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec11376809so262888f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=xelDLW6l6iXs9ZoDFOmHQsp0bsZzPkoUgl3187a5yibCOqy6NXNR/sEr/llgR+d2Pm
         kY0KqLS6ihLuU443aGNuXz/2ibNLDhkQP9JWFiRLHkewYDyKBXxDB1fX1DRDFgsmr1VC
         IWx6iIkKnoKBnXyA9lWBXvSJhsM97xDYImKafcCsqsYu1CzdK67x+9FOD/6a6PyFvr3N
         XMKUeKldYGsPZSzWftq5W4j1zhz74baZbIKtrVN/qlweJoRVjya7N9HgEq+RshjlWLz9
         iCjEBg1b83Ai0DMTpQqko5t7ZabBJWIbxcATzbZG/wSa2f1iM6ca3lnZQWAaf5A1qJV/
         5Msw==
X-Forwarded-Encrypted: i=1; AL+hErHcfelj3R+w9/T0D3sFaHvooguXtgYZbhv86G6cyQDowtqT+DKUfByepTgab2om/57p0Cxb9nZDuM0d71o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEml184r7TmsxvX19WRA+o8PfiGBlsZOpLNYs4yPpkjiZo54fgV
	iKVnGA/+RF2csGFaCq50JyJfkFDT89CjZ+i87HNiatDJIRy+VRD+6pUG
X-Gm-Gg: AZFdTZfvL76ibvvw7Xq0opuCIU7AcnnWseL8m4PNFAmYEMFo+SM3pfCqfQBQw4eZVV+
	drcv6vKEI+6aZtkmOfu+Qt5Az5VwKPGoca1Hxt5W1a35abuPTNfodYUF8ed2MDZ96Ti0JVp5dxO
	Ug/wxAFDDcOzeeXN+1wew9Eg3PDdiW9iM6hfhBkZ83sJkHv0vZfmUr4PDE/NvB/VVsU+i6qpT9M
	DEHNOrOhlS7uJqRKiPy6llIxwAsVP/T41UNP/qf/3iZ0xvu19uq8ntOW0VUX5R9dqACAgtGVwom
	scg4AP14xO/ESNqTclUGyp2sNYyjfxu5ZkROA60iIZnGDSSCjaQE/+N/U8UaqSnKBbZnvEGx4t5
	XoQmqNEMKKuAmPPAG15uZ+OaHCEA1gOcWhxEYYfcYVO9JAuPQxpkWl947zbFJ1vbefvHknnM6hh
	uHNfaP1NzNmgA80apus9HbXYifl1UW7EJFV4I3QEk0aToFF8m9t2rCNS6he5j5YgDYPNttDfkqA
	2YVDkRbxBhA8XR4IKcvLetuBLZmuuWuR8194ZDMBG1GAjapwIYcxMgasJ1r2QNZ5i4kaUhgq5ae
	57y6mMVykmfOwS/d0nJbra+eRE4OM5Ky/jlaq3bvgpG08+XHVWpOlPEqtgw1qpE/FrQKnncw8Sd
	94R8YuNFrwJw4PmdhFRjYJ9VS78RPKg3mTV/pDzV25p/fUViGbwpHyKG2elJaqJp3HBgnrIGbt2
	jHAh6wBEn+9VpVAg==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

