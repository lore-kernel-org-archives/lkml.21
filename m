Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470926;
	b=WW05ed9y89naB23pNtUTumas1GVsjZAGwSMqGIxORlSk/vWDhxlJImCb9Go4Yg9w3exg
	 HxaEjC7HzqBo4VYo6sAQLKnGiEFxGFEh3GltWRVxUIOMiIplBL6LDoYbiizAK6EXL0OAp
	 42pB8f95CvOmcley4quVQPAxtd7BxbReHtWh1BriHGv3E3oCQBMsQg7wRM9Kj2ZboKLpZ
	 N0qk4l+Jg8Nv9fmaXcDywqrs9xkyesBcOKJFVuyVsvkYSgM69vgckr24Y1W2cmhPGGDRY
	 E97Fxz1Q+supLqd3HtLACpksOoS2/5w+Tj/Vhfp3MsSUucWp7u3e4AQi+Y9v6rKvLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470926;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XzMsaIQDPOjEPYjB0zDjAc9ofYbj8Vm+Zcv1vMkRsao=;
	b=g5fDmCJU7mFqcj1K6rcNG5+SOEyy+RdCB9uFBbTOZ0+e9V6NJjthW/womty+I0MZJxxL
	 xwoRDLacendf9rlgcB83YJkK72lLfdXuuhaDjth7bHLQQn9ECVMICtKQRqCV5QiZjJDvt
	 Wqps9srnEAXRTqAJQQWItKyXMQIp7/YchEE2d00RHlVnCvS8i2jX8x5dxQH0HN5FO2qby
	 0XaV0g8loh74gri3XtG2PFI19kenxKmR5PW+ywcN8ha/7hWcbZNO5QyabGT/q3VFDXzCl
	 wxp42drX2WHZANkwBRdaCDgP8hIA4cVeeO5OTSSSBb080QqYDTLSrezS71qhPzoCs8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sudmix.de;
	spf=none smtp.mailfrom=sudmix.de;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b="r4a/IJni";
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=YBgfNmkT;
	arc=none smtp.remote-ip=46.30.211.176
Received: from mailrelay-egress1.pub.mailoutpod2-cph3.one.com (mailrelay-egress1.pub.mailoutpod2-cph3.one.com [46.30.211.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B03606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B03606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sudmix.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=sudmix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sudmix.de header.i=@sudmix.de header.a=rsa-sha256 header.s=rsa1 header.b=r4a/IJni;
	dkim=pass header.d=sudmix.de header.i=@sudmix.de header.a=ed25519-sha256 header.s=ed1 header.b=YBgfNmkT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470924; x=1797075724;
	d=sudmix.de; s=rsa1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=XzMsaIQDPOjEPYjB0zDjAc9ofYbj8Vm+Zcv1vMkRsao=;
	b=r4a/IJniB8Nfg49zTflFrTPHIE+L8UPuxqIB4IuOyNFSlZJVHdrYx+owQxRkJfsli/QEdF278fpey
	 epI4EFxyuPmxw5lO1aZ5fNCAyFGdAp1BpiMlcfdbHa+ut2KK6CT14iC/G/2UGtr1RzGBldiAqJN12o
	 0xZvYeAhn8L9SlSkBDX4VgEDFLmhbC2I2wVrchlhKFHyIWJFImS5c1b6zHQ4LPIoKLcZEGJBkjLSoc
	 XMnwrMpEIjHjYWm6NXe+HLMhdkvUZSPdzs3Ca/pRksTMHfkLJ8lTnmX8g7/lD6PAfGkHfrpOMfRy42
	 niwT8py3rKdgbfwLq/RPPhHL3Ozm/6A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796470924; x=1797075724;
	d=sudmix.de; s=ed1;
	h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
	 subject:mime-version:date:message-id:from;
	bh=XzMsaIQDPOjEPYjB0zDjAc9ofYbj8Vm+Zcv1vMkRsao=;
	b=YBgfNmkTZvN/zP0d653HRCBrnq4NftecUH7PZbmDVO+6h7CEFaA5LYwdWshpkop8h3ndKNr9hbOut
	 82jW57iBA==
X-HalOne-ID: e40e2dd8-f0a0-11f1-ada8-5feea43acd8c
Received: from [192.168.0.225] (unknown [94.31.108.188])
	by mailrelay6.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id e40e2dd8-f0a0-11f1-ada8-5feea43acd8c;
	Sat, 05 Dec 2026 11:42:04 +0000 (UTC)
Message-ID: <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>
Date: Sat, 5 Dec 2026 12:42:05 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
To: Alexander Usyskin <alexander.usyskin@intel.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Menachem Adin <menachem.adin@intel.com>,
 stable@vger.kernel.org
References: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
Content-Language: en-US
From: Joe Finzel <joe@sudmix.de>
In-Reply-To: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alexander, Greg,

gentle ping: I can't find this revert in char-misc or mainline yet
(checked today). Is anything still missing for it?

thanks,
Joe
