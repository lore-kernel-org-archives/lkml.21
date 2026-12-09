Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806819;
	b=3x3u/PX7aBkSjZbjhjvckMtoTGBhwtOvb73ZX0VxfFGpAG+47DRxyRHt2HeAx1Et/nuv
	 ZnBHzDjDTT3CJXrNQvw+p3tiweOKarwph+dEayNTG1YWQ0OgHrf67MHLKCCDuAqGTdDfR
	 jUHlhijLcnppilL0Ydtrr3ZOkyPXXK7FrWq/IJIsuPU0GUAyR9l4vy0k7pp7weuByDx4f
	 nDyLL/vCuyDGAwdgu0dPRfj9x5hbLf9yG+zLEOEqt43G4AwvpgcBaA5k4UTorE4RXoWFd
	 QW/qtRTmWu787MLs6J51hwseQ6TTfcPIfH1WNwyVsIxNt99UYsQepFQcBcxofm/VlHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
	b=RWYvtHT4lZB1qyprJ6K9T/GbjwneEysFf4tzi4iTrU/Wu1/Wm2dZgSom0wUdoP96Cww9
	 vwkiwSlDHUt0Su1GPEKYtmUBvEQoLncwfrE4xYLjkA/ztakg0cxPSVlKt+TGrq3UlcCL9
	 J2t1bDvzo/11IfaY0Jljtnl0vQxa7O5ClHn0U+tUBV5iW7rsZ3P24TFC6XusbdCHhuX+J
	 Eu78XKg8/GDt7Lxy9U5SFHGwxJahTRW2pzQdH/riUqY/4WmV8g9ksN/zILfPtkQnsddbK
	 P6mHJWTfsmfVtPy8K1cUQ3lLWo44CxP1i+oSETr4dCRdtFpR04W2LKi55gWWda5oPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrC8cX3r;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C45606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C45606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrC8cX3r
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso291414b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806819; x=1797411619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=YrC8cX3rnZiyAzHev16DjqupmFLgDtyqvjJbQbTEjOXbwJgcsFY9LVjmVxexdCojNQ
         yb4ruJeQgcsx/w948wXHyzu4qSAx308AwMVZCyTq0bEqtnVkGGkpvgpEGGBgRHoMXyn5
         SU4DBaE6OSk4b619riRPRUgKxOVCUz0ZKV/fF+ijNSWY7x2vTeMvph+VK1TJrpVejTv+
         obNjXW4p4EL4+6KXwbUtj7nE/HdqcQ8oHpTssuU4Rpxky3i1+gVkzyYiAndppPGNGuwB
         QDl3tY8pyujIFfkf2pmjWS2KNkpU7DGzOGrsn7eERFcePK37QdbcjqYyqfnmFznsTC4z
         RmrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806819; x=1797411619;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=amWm6pZKIt0x4CYZh2pGpOXaAmnsx9VBafqwGcHFQ1ZFMMG067saoWhXqRzJoebbsa
         2MN1iygwKazz3x7SDrYAvtR+YgVh8rDWUDOnhkE7JDcwDfbkvhGEsnqSBX7zdVOcUt9v
         +G9MdajM+VS3VnCGqH1ZFMcVT9/jY3DrnQrwfr40r0/5M7HFfaiNWLXMbRIfeXlQAw8Z
         V/jSf1qfpYNMegjHKN042PZUBu7E5eS6f4bq8VpaUg0quQ6tlAuUb4z1vsyf4bf6WjKQ
         4OJbn9unyDXIUv7ciw+yINlXuoO7+snQlc1FuKNrEx/0fNbJw6VQL3rx57zuyOmr8NHV
         X6ZQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Qs+sRWph8t8UX5bdniWKv2dS4txFS+I6XYxc7bWE17QaR++8lElV2ZvU2DmB5Ku05+v5DNfrIMHnFUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVMv672sh454q9bUC/zFAIRhmSp/+OZ3EHrQytWrgjbQ8WYfcT
	Gbg1FUpbezl0EzVDLNh0hx9ScHLMHJzk9TTRUIHddRVfmT8QINo+4HYq
X-Gm-Gg: AZFdTZdskeESZiFoZHzlVuURKMQb0iCIULERbLxRLGlOma6wZaXJJAUXeWuP3TNoIWJ
	3iAHaFsyWU/F+Nmli/EePdPH6FIm39y1NWnCh/723SZ/GqTh8cc6mzXe98yXFTRNiUJaqxnRFfm
	MBXcCx9/bcor7+OEEngT5V7t7V+K6ocDCbGk4iW22UjAsUEhBaW33r6e4oL50RmspFlSzVZ7lRu
	F991Mk8qHbPDIksJQX9BvoRiNPEs7fa19VisBWWG4FrzlGFROzsOt4K0AHrYdikwLXNPLOoqgc1
	8c1nYwQItvQjpRjOfu1uLFpB3KK9+x5eYUhEPB0cfaczg7AG7PduEj2H141+GnGFNz+10n4ioVz
	gpXJ5MFmVcMfQh2xHDDlzj9FbqXmTufaSWcufJusf8g6KtmNTpwLmvNcBS7hIO8LrSdoOaYdQbh
	75dVvWfabPU/TFoHVmMf+fFomZb9X4bAgrx5TxGH5HMvnQ/5vYj87Q02+GszsKdUGY0w4Z1IU7H
	vdvkNgHNdDHn2vfcsO/iZc9w+e64dAKiUJJSN1+3INv+WZBERlDklBsPwxnb/j4jNHlA4NclXW7
	sWiS+j9tucOyf1BQrR0ZYFl7QzfC8sicVqPSS4snevo1HACRnw==
X-Received: by 2002:a05:6a00:4acc:b0:8e0:d02a:bb99 with SMTP id d2e1a72fcca58-8e5000a2a81mr3184259b3a.37.1796806818518;
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1265952b3a.48.2026.12.09.01.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 05971413607B;
	Wed,  9 Dec 2026 17:00:15 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 17:00:09 +0800
Message-Id: <20261209090009.267177-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Michael,

On Wed Dec 9, 2026 at 9:40 AM CET, Michael Walle wrote:
> There is also the param header version for the 4BAIT table. Would
> that work, too? Unfortunately, I don't have access to an older
> JESD216B. But I guess, it should have been updated.

I'm afraid not. The 4BAIT parameter header still says 1.0 on newer
parts. Here are two Macronix flashes, the one in this report and a
newer octal one whose SFDP dump is in commit f0a499acb4b6:

  flash          SFDP  BFPT              4BAIT  4BAIT DWORD1
  MX25U51245G    1.6   1.6, 16 DWORDs    1.0    0xffff8f7f
  MX25UW51245G   1.8   1.7, 20 DWORDs    1.0    0x000f0643

So the 4BAIT header is the same on the JESD216B part and on the newer
one. Only the BFPT revision and length tell them apart.

Unless you see a problem with it, I'll send a patch that ignores the
4BAIT bits that were reserved in JESD216B when the BFPT is JESD216B
or older.

Thanks,
Cheng Ming Lin
