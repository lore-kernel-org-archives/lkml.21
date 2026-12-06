Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518567;
	b=nsA2TTudnWPrF8WBDukjKDC9768QHjVAcmDusCjSxuH8epZkh+FwiDog9OwttjU4TPl1
	 dTdCb4TXOrn6xOrKAQFgYG9XD1KOJY6jnPNw6BwjdwKRyw2dYggtzrpwO5J2Os7OptXDC
	 tEtV3gjwIjHKuPI7fPpIzmJ4VilpCnDol2fg+I7pVpohxYnbIDY+tAdYyq0+WRY+oll0v
	 63oSpdr4SUzz8e3Xnb5cedu2EEK/Q/0Bi4LeyNsLBIE7lYd0Z0bp6ud+vFq+flCJoyLXf
	 TF0MPcJ68wPmB0Hq4mE6++ij5kew4piwE5SnRIn+76G16MCqKN+w+cC2TyF5FPzn19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
	b=cb/NHVYDBNynaW8lBYts//T2nRe+lUAgJcNyoRsFsY8akz6c1YjKmBk1SKsJBRngL4cQ
	 R9K0mA2WJ1zfrJ0TBXFTLG4JuwNILESA11th55Su06UVv900Q07DvL3hN6zAIkT6u9Zin
	 xyaVs74CupOWqtMAG+7DiClE8AckGeFWQf+rywwi0y6hb+9wuiLea/MF/CwxfUkTUA9l2
	 4/bUGPIcAVpUIoo+JpAkQME0xi15/k69tq/FN39OyBeGEyF+Em4Y9WQWy708Q4aAfxjEF
	 dE/JZXAt4oaV4tU+3L4TfAqyvwsHSSMCFWVsoK4b/9RmLJtpN2wfTFMWbdRAb4JcGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bizVyNFk;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18E9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bizVyNFk
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dff56e9033so253396b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518566; x=1797123366; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=bizVyNFksup76EQlSVuGKgMg6j+yDtZKie4zQh1kHa4qcC1rpwAQ2kw1fJT9mJd7+i
         tQaUHkBrVuwMvEqdoD3ST+7FtP+SQSU6+sv04KwPjpZ5sVOniXy6vTpdlQHN2wWxzcpo
         krKWmFaKwuC5PpAqEbMrGoE+nzXF3DTnAbeb11CKS1qDW5aiOC8BLf3OydgAclvszv0c
         RMXDCX2XiZKK9x/mZ9vCI1f5JvJadEqylYXzdNcltwZXWXcQKpQKa6/7emBnFAOjsjwG
         f6bcnt+/GkeaW32K1tOT6ehHDI5SIxtvFhJAxC/Sgq712ciijaUdfDifQaMUQU9mu3VM
         WsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518566; x=1797123366;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=PANOnzdoJaGgFp/1bvSuvCDL11rrK+kZWFh0WTfia/+nyBYnpuENUn7D4RuW7pGyWQ
         h5oMphdJ/0xRLjPEUNsI1xw00EfI0yp46GMaMnxOjxTOQOiWnCRgLaUCIS56qFy2b/z6
         yUUJQFCwwtyShTr8FRvBrH9nHDS53eIWHu5je6xv8t/jvUM8++aFH8r1+gVyeJ+K1FbC
         N9r0ZwK4vwKpMiFmIL2h119ycX52zL7G1u1x9soy6Kyrql2jmOHXzGdCJ2dJynGWVKZ1
         BL6eolRvSBYXbi9eTOJRNlk6G+E7ZM4oRhib1kxCKm4/b2IE6y9O1HaaIdqAHkarZe3t
         qwOw==
X-Forwarded-Encrypted: i=1; AL+hErFxvwVCpXonR3yrpjlxYOq1RaodaKlI7hYHKsVeVtghWRMsh9s2UOxWPhO1YWvZpCkMXTdhXOn9x+YaCUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFirKTfqrm7aJWnzlhslRsVGvIciFwAM7eDZMx1LcROFlthnEef
	gg6txTAfpJV3SDSy6t52VJx+J2TGPDkXIujBSpiwRvCJP2uUx5cGHY4E
X-Gm-Gg: AZFdTZdH9ikS++g4VLLh+nwWIb90vwgTBbt748QEbKa9Hoit3f0F23FCbs5jBB404J1
	5YL7GlNQNW+YSVT50BmjYrBDDKqcB2rapLHpmDd7y4zlEtkwzY7HPH3+Qh7rTHaF68sRX1f1Hgm
	s0aL0rHZzu+3NVEQ44BlS9fPs0siI4vk1eiPmnY4c+rN/GiNFi6d3QwIYTsZoociKITsgpTVktZ
	j47x5fb1w48JVhuxcakg2Ju6IUCPNXDmG3SYVcXys8MK1Jf6DsDT1sJ3834W4AzB/7YvzlJBoZV
	EAGbZO7ztLs2cZ3sVPLZwJAUWAb2JiOGqB70qA98kn6pssbx3Ue/LNdRF2oQs+Vf7yOKCF2ccj5
	/RJqitI/n/8V6664YfxysVU+bEudWC+7ImlWcOu44tNRr9+vKGMjKScr09BgKhjFU1zVnTiUO2g
	MtrrGE06htuA/SfratSB8ksa/iHx0V4gzCL1ALFnWE0KVyfUIaVoe9oQRLcHR4anAR+4rGVMDhV
	2G71FpvM8opNwPE5C7omjNvQa8NDUPNm0sjYdbqpc4ymtdoJgohjfGauxfBQINI2UW4tZOaoeHo
	uz8/OJT2aClHcPDrp20iQqZo+ORMyyrplsgy3IQjRr7JKS/0NxsvJJOrZqTRWojBC+hIAQj7VN5
	GoGQum4IDsFZm9Ps0iD8n7PARUxO58T2vKk9MkbbxafRD
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr6232221a91.5.1796518565971;
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
Received: from ip-10-0-133-213.us-west-2.compute.internal (ec2-3-42-157-84.us-west-2.compute.amazonaws.com. [3.42.157.84])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm3118979a91.0.2026.12.05.16.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Joe Wang <joe_wang@aspeedtech.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 linux-aspeed@lists.ozlabs.org, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
Date: Sun, 06 Dec 2026 00:56:04 +0000
Message-Id: <179651856449.2285.12959616748149535994@gmail.com>
In-Reply-To: <20261203072647.3026031-1-joe_wang@aspeedtech.com>
References:
 <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
 <20261203072647.3026031-1-joe_wang@aspeedtech.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Joe,

Thanks for checking and explaining the usb_ep_enable() guarantee in
udc/core.c. That makes sense -- please drop this patch.

Thanks,
Mitsuhiro
