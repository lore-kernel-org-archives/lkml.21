Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911551;
	b=uydjrrqzcyQziq+RA7BM4+7kquN1xrhe8S1FGHzdsVoIgm5X7zXPpjT/+jhxP6ib7Ebj
	 dlz2nkvKJHNxa1lcNtWeEHCCzJ5CfdRUc4qnSDhEUr+Mu5vYS5SYuFqXxrHc733giMWss
	 7cW2Vmr1rxl7X40YoeDBPTCLaiE10QtG+LwG7uUoYzDbHcBAyYkkG/whPTMv9EXNK3L1C
	 CovAORaA4mJ8gw7ivkqAWNFmVdvbyZd3lz2uqQMsj9Y1mZP0+Lf6aTPS2DiaFo2wDxoCJ
	 oGUD+H6KHWU+0DRX+cQ1abKfOvgri1690Hpnt8M2PCIwDo3V6gtTaMcu8Q/KpHkt52g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x4YdykEfcAQocIaDTXbEJkkfYQ6a1YoShIOxrQX1NL0=;
	b=DGG7mHg0dRJnIvvLZ9ER25lkVIF43jlhaD8URSeiJv4R7tjpMMxoMqmEgbwW71p1RhY1
	 JF/XL49SU+3fKZ4dlGfqDMxdd+HHnUC+ak8Clm1rGwMi9MQxwusvcKQ7OVperyqnjwdTL
	 LTyXYfMn+2GmJnYN4M1mTFjmkH2QIyiuoNl5fwB9lUkwP4ex4XJIV/Bjnpqz9k1rZxI2y
	 6bEgrqu8rmPcc/ltZB7HANep0wtWQeRNwFf1vB8qbXPJJyahMcrNTsB4r7VM1Btkxv5ET
	 db6+VQ5gaTlVFowyKO5tZync5g+rgxL4Pl3H0LnK33UsUInnG3ThKjPGOMowZ19FV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IPK6ZWGT;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B9D606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B9D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IPK6ZWGT
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c38cdd5b7so86172741cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911550; x=1796516350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x4YdykEfcAQocIaDTXbEJkkfYQ6a1YoShIOxrQX1NL0=;
        b=IPK6ZWGTS1qrygHKXm7UsNMskTnPQKTToamXyMiwASnA0ROetFzTzPEHaiOQR0xgcO
         VBI//+itdf03GjTWTObnBY87VmRkTkAkzZ3vIgxE/3a/ZCEVfIXjPFnQlmnMoqo970li
         jzEJmYsVrdKiA2lYD+OuUhalokhE3WngfVqJnl7zjoXLC74G7wmlyIX0oAzcy/wwdw69
         dYDMvDCCItYaxbh2IbTgic+XyO/AbCAUagvxTm9n+59FuSZyF6cLKadUAcZBHRghmCn3
         kr/QambJ/oX/MKRw22+p0Nzo5hjiHzmfklnFTS0iL4iX4qrafsi3ew7Cbw2PIrjAEibE
         5dhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911550; x=1796516350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4YdykEfcAQocIaDTXbEJkkfYQ6a1YoShIOxrQX1NL0=;
        b=CvEK02mcOk5xJ8Jt9SpuyJuVLBH3X+RlQ6azczbi2lvTnx4kqhQb4yQ3DcfRvt9plq
         qy+8owNkN5mZYoCBLoSsvHOCKU42EHWpKLR5UJDdMjDP2SiF5bME3TvTsCXEKZ2kTTqf
         xDZbDRzXVLhITbSdZ2piY6Uz0fVGUDk5jmIN4bVuqEhpL+yEyiCpBd49WkfPyuZ3odGx
         clr8wnsv1tmahCy8hjDA1QE2Vn3K5KYa4VLqu5UldxkDEP12GI6sXP71zJLv3NdqRDiF
         eEZzP/4tpV1vdzn8t07+x87OpsTbFRwuvgjziAOAzGBypX6JrEBtdf6fnPG/FNTLoUrH
         C5ig==
X-Forwarded-Encrypted: i=1; AL+hErFrYR9RrxaV8DzcYHDKgsTqUvTbuyxBg7DLVaZdgL5Xj8/qcXp9Duqqn+JKV1p5lb7eW1BasCGcWd69NiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zmqEzEmvRaFTqSeG9V4n/Iv6yz2XTyfbts6r/vppcMdWxRNkL
	DM9P4SBpUOIRNIadRyUBUoHEhLq0Tp4aDX1GTP/m9HgRbRewfKLUWC/CYrh1CGdUW7I=
X-Gm-Gg: AZFdTZd6AzSU1p1342ycy8n3Gn/fuxZfxl0iQOhBuuigVX+/UYrOzaP6HXLLTT+mzf7
	CnVM8JC7/j5xt32n6Ci27gGwUeun23DxSnWoKxz92HcHActogMeSf6K1HkhlCM6j0JBg1Ct23/u
	tx4a1ICS0aet8INjKC3BGuNHrAdR11OkqWIetqPCUV+dwgf3hAkDQw7KiCI+Rqo/VY3DDlls0KE
	e9t6fnD5/zVjN+y7l2+hf1l/E/d8MTOgYnm+ZQvozIbkFYOVpAZ4g18i/CitkosZgLHjelrlZGI
	fNuar+MGQTxRBNbAQdWBGqghElTD1wrIqr6xeUhH7PHZdmeUVdby6Yss66R6RPThKjnGoZNY75f
	UwlMxLOyOuvBWvmVThVwhQHIk7G5U+BDUlIgnYh0psHG/OfJmiLmGNcJ8CrRy/hX1B+oIT/bXBz
	YiAJYQ7c/NBrRp0TUy7pP1UydFsMa7THlTpXoRCC0tRhau+nNvih5zAY6kcepHUFOcp0zqw+4Ul
	kMHEOJWlxc9LsZ2PRzjSLpFBrI6ZSH6+9rUBB4fW5sE7M1voXNqS+K2sH3aau3Olde/dbq17ckU
	o1kX0Lh2jzn3iH8r7hXMFPy/700yKSxttXCk0wtotpgnuVZMB0bFBP02vmoeFlnaU9NFZZwblz3
	11jnL8CWDiw5QU752GYHNT6c=
X-Received: by 2002:a05:622a:1904:b0:55c:a7a8:c648 with SMTP id d75a77b69052e-55d769314c4mr530075211cf.11.1795911550336;
        Sat, 28 Nov 2026 16:19:10 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7887bec2sm244303141cf.22.2026.11.28.16.19.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:19:09 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Sat, 28 Nov 2026 19:19:04 -0500
Message-ID: <20261129001904.79077-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Nov 28, 2026 at 09:21:58AM -0800, Zhu Yanjun wrote:
> Please also modify rxe_mr_fill_pages_from_sgt() to account for
> mr_page_size(mr) relative to PAGE_SIZE when populating MR page
> entries and offsets, and remove the obsolete WARN_ON() check.

Thanks for looking at this. As far as I can see, that case can't
happen on current rdma for-rc and mainline. The only caller of
rxe_mr_fill_pages_from_sgt() is rxe_mr_init_user(), which calls
rxe_mr_init() first, and that sets mr->ibmr.page_size = PAGE_SIZE.
Nothing changes it before the fill. The 4 KiB MR pages this patch is
about come from fast registration, which goes through rxe_map_mr_sg()
and rxe_set_page() instead.

So I'd like to keep this patch to the copy and flush bound.
