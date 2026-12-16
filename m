Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423450;
	b=2TMLo3E3bZCCKlDgPHXreGbLKkj3m57CZnfBRJqWOCn+u4jL0sQ+eXcW6gKJQ4Gxhf2I
	 XvW3QvNmWZpTRweORMsMJB0qy45Ep+zXI+a1r+9gNU8oj7sCZH08j0Kv6SHjoixzNp2lm
	 6lr0SgFdYCS6DPzHtCNg2gHxijeUrYt9B26DPyNGD60nti3aHhVRGxyyXnGSZcVj4aATS
	 n9Too9NMglZ0bSrSlwokJ5+4cwh56pgRQHRwaguFsNbn+UTc6ovIL9vhepS3+2eWLF1Sf
	 6UAI487uq5KaCyeJbDl2DU4NCn9eCSz7sAWwW9c2xIbNwszGj6vGnnG3ZwCuoqwmIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
	b=LGWGvbLRi+uSqJ0hnXHD/tjYVMBbgiMjMG1RzhbGOODzJiW6nnJkjT388FMHBzp3R7+O
	 fP8MLVIhJ4XtywcObYxNZ4DrIvFfKlTnTpBS0X6sMY4WkZvYpRVqtwlQ35xE4eIdSQO2T
	 y7JvzXOQsFHQYP3iDXOiVpuiHQkKOfW0jDaRO0mpjbWEGArZN4scCIEEhNrZK1NDwZvpv
	 9PPUc0O5Gdt/c6d6PH/T86gqAtQt5WTde+HsfwT57cp5EjQ9P1PrfKcLp4gP3sKVXEmrr
	 UTJ9gt2OILvyKUEmRtvtEMLiiUvz86MmN0g7J8rAy0hO5UA+J37MYIu5tBRb2AaaNYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TZL2HOnS;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5611606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5611606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TZL2HOnS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4e8cea62795so938781f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423448; x=1798028248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
        b=TZL2HOnSanL4VNGEXbRpo1IekAvCr/bixECLR1pqktADGddQtkwaLJKxMZEx749LGG
         dGychbl+aGnYWSS7GBUtxBhYPIgLTV5A0HxHYet6GzWxQTt7jc/WtnyJ7L6h22D2DKrU
         bmicH9O72djgsSyyd8LvIJAfGQ+m+AADnoRmZe0kVp+46re+HFY3OmlnW8V1H8S3rQ2z
         GFCPwe19m2VQDi8tTqIQWWJY8Q3oVt9rlDkwamjqV4snwQ4w1hIf8vFN8WZdlLSPpMCq
         eRNPcbXS24s2kD13MOdDCv8DEwxqaLNJDQmt7/h3XW9Kck1c8i1G74Yl2J/AocpgkjX8
         ALoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423448; x=1798028248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPjyIEfPEV5nxoAUse13rjGLqJhhl1MWL83KO0QjfEI=;
        b=DEXZqIX7DEExrg28RjK69lUtJM4fTLCQhHorP+gWS0QX48TlGfCJdQZUua20+1BiFj
         dT2S9R31vKybM+ClN8VsvcGVedHhrJA1RM80H0nkZj/Dwn8ycmzooDqb21tvyZBZgchL
         qS196Ww97LvjfR+B4iRAVT8X2HkrHOePFUeU6ALQmCWc3w1ZbgRsFN2ocmkDGBJkcgHi
         ZCQTR3j639KVskal0U3O2iKS8BiN59qCy76XdMggRZEMM4QBxKJLK14InKLVkCOoLRfb
         qupzi5+n2vwBDFeBbCuPYiiT5sQvQOoYcsKCrwWuEclg+SJqAFexvNeQmLBqVBLAKfgK
         rtiA==
X-Forwarded-Encrypted: i=1; AL+hErHUNAqMe+c4qE+LArmjgU7h9qrUQw6nn7c5SXyj0PblEICxORDy/ZiBSd0nEz7CSnpiaOwfNHoKE8sBV9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVLZxe0VUD3fYqHDn2JhpWlVuQnupNl1zaPvWlRdTV35DWchFg
	7VA8SxmvoogllLkaiW0ljo/IDGF3oSc4sx6k6Vfbsnew9Bs+9H1LFMTvjNIsXclSAPk=
X-Gm-Gg: AZFdTZcofH9SLKwUIhqwu3vNjjClv39oKdtuUU6f792oUiPaED+kzYjCy5Uf+ZDJilb
	YoRI13483mYheRFFzprvYMNEVntctuOyorgdOJmwEpJ31kJ3m2hpCXOxLaRCldBF8aKs2vM6j80
	/znUCAL+Rj8SU5cNUN/BrSfYhNQ4iGs0YX7IAHppqw0GHhgZhBy0pxQhi3UPs4Q9U9LCPeH2b2t
	gCoJLtpSFxL1M69o1TnCrGVLQC56Lk5wePj1S7JUKNobID/o6Asxzgj9eN0Nwr5YrNzG7frXLcV
	HTF0me1YycMZEyJkUaTNlf78wiPKs2FQ5lj5LOAO5F00xP9NZpNW3olhlePDev51c7Tkr4A7wV4
	a7U027grvwVaiYIpWAzKnQeCuePqnlKPk5CAl+r9SYfFqAz9XYLb5abUZgcrrl3rBpsVISTiTrC
	i6bNWG4iMpyDbVOp9ZRKMFL/QRztIx50bZw0AIccyrHmRrpYTNKYvHAwyKiYFOdx4WWkhs+0czw
	k5KkEY9tlfSBujOkTYBwkP2PumCSRGJPaJ+Hss1sa9ZI0TR9QdlZ8P44HHJZUSg32YmlsO1qQYr
	hjW2nGa1OmJvzhHj2mMGMTcM7erPg8fsOp+yS4onUpTBdMJdz0E+4+zlzy1w6aROdFgWW5z8mca
	GxocqqSX8yABRLWs=
X-Received: by 2002:a05:6000:4a05:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4ea7a97c0admr4556229f8f.3.1797423448236;
        Wed, 16 Dec 2026 04:17:28 -0800 (PST)
Received: from ?IPV6:2001:a61:13ef:1201:eee5:bb2c:efb1:eb8? ([2001:a61:13ef:1201:eee5:bb2c:efb1:eb8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm5491092f8f.8.2026.12.16.04.17.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:17:27 -0800 (PST)
Message-ID: <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
Date: Wed, 16 Dec 2026 13:17:27 +0100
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
Subject: Re: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 18:00, Crescent Hsieh wrote:

> @@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
>   static bool mxuport_tx_empty(struct usb_serial_port *port)
>   {
>   	struct usb_serial *serial = port->serial;
> -	bool is_empty = true;
> +	u8 buf[sizeof(u32)];

Hi,

I am sorry, but this is ridiculous. Just use an u32.
Sometimes a simple cast where you need it is the correct solution.

	Regards
		Oliver

