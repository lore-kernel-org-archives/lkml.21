Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586215;
	b=s9Ieqyx6XQoyDRYr2KBgh0gjwdVyA/gr25D6+MvQJfDgwQoyjRgMyANmJlvOJKZDclQZ
	 +bdPGLMO29n3HRA7ITxrQnE3hvXMYu7tupObTAqvfcwFOrwVaOgEUyzwKXatJpy5niMWg
	 mZPPGDNKSDIYbona4GDzDB0v70Vuw4jm+q5MPQ5ecmcRCsf81iKKRgHkJLyPCS884E9OA
	 cQ/Dkfs8H4q6HhOZuL49OB5sre7RTGtGg2R1DxzXP4qWOQAZoVHK0cDAlU2s34yeLefTJ
	 wRk1m1/t1VkiVgXSxgFHfSCh+Sx+cTwUK64umwyTov9Z0zMbpznTInKJ9CcEYmSOmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
	b=OzHBP3EMMFIa+KRgV6d69zlj+8RcAKiQ9ndbkXlN0IKOjknq2YgLWm2PWOFJbLPmiOVP
	 EjGlRKBdE+a/SHbNZkD1VL8CF1ydhskThP2QUDjs6hSW+a6l4Ta4XDTOF+Sis/QxhJLZ/
	 Z+/t+n8d3iFW8xxRQZBqZ3pCJu8UDTQxkXQ1HCQ0i8l2k3UP4m5aFZZbVpvTr7oo7Xmak
	 Mmbb5jqH/HULl5FJlrfmQbOSPpE3Jcpn9Rk3HrYmyS1CgvAeqp3fjVCEBAWfp/0ZIN86X
	 V5CNll3twjL1HRDcS7FtU1GC6KdO9zD3cwJbHhQzOZLDl1uw0hftWvjYpqDFLcWJP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHQ8M2CL;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E8D606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHQ8M2CL
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b503e2a87bso23817997b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586214; x=1797191014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
        b=PHQ8M2CLsdpqOvFs1MbuOGQVLqLtKkAhIFKcSW6wzzgEByYUBnpJUTjnN0ocxsInRi
         a49rt/azHUPH3TXaU36B0jwapRzHlKR9fpyQpCI2HeH287wz0ZiCKS5ZvWDfuKX+twVw
         giUKPC1iGKmUzyK8MTA0j82kmVnypArPBdi5IZxFy47wtW2eTPtFE6WS+idTOJOi69Af
         8+FLwbkXj9QQcd4UKLY91sBnktDJ3IYRybkP2AGrG5v2KIoOJC8DV/n2N8PSmRvYEsIC
         aLWJcHqTFijifvPValgD9fsowKQvPSLRpU6EbPVdqRGj+Nl1zHszE4noDisfc2falMgu
         Y5jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586214; x=1797191014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
        b=KMeVdycVksEqpiyzSVoSI1MVRKuLkMhlYfvGcDRoBqWt8GgHdvovQ3cxo3fgTUvFoq
         pza96Z2o047D9W8XyJuaYh3+NVgQeQKTzXF+HIODNzy3r31DmvcEWSERDg73K4gX7UnE
         cjUWbbr7YcAXHj4Q6xLceClfFVBqbz2tBr6YngozyDTjPx3SUFFQB5JS4Vo03RE0P1hm
         0sl4aIIghz2gJQdTbpyzgp3mC6OH+HJvUviI7NdlzbJUyMHF/ifCzLy9qtSoE6ATolCP
         uwmFTi4Usui4+HRGhYU+gDFuEwjb+uNLWooA+10aWwHQv2KjN1P0edNLvV112RjWMvjD
         X8cg==
X-Forwarded-Encrypted: i=1; AL+hErEB/gOL1t6fk6BzTBfyN5PT2q7C3TMc4U++zXkCGbGSeBDRpsNVuJwl5F44kNw/cJhauBwLPWKo8UeP5xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUsjQBJOI8oyc4xE+LZEC1+20yk8cjFlcKTig2xCnDFYJHolM4
	rptRS4CGzSdNEs2CJzMSmpQC5QfvjfcyV9ptec5gYepWWm2CtBwSFdKs
X-Gm-Gg: AZFdTZcSu+vslctgsLOzeXa9WiT/2m03CGesANNCVc3CJ9Sioy353WZ8YvU1aJaXwDV
	QpVkInZLNV1f2Zrpn1Vp/8Yhb2UyR1Qai4lcwBp2BMQ7VP4GP4aPIjxuZ5XvpwPUXgDw/acc/jg
	+WG8TSJbLcBs6HGfMFjRcx8eNFdcR4g4hf+bFRLF3FPfsJoq2gduJo2IzG62q8h8gJm1Zg8gcsv
	RB2Pw0iKoh4LpdBrMiu750dHAeE+dZNuPHaWsqIkPiRnobWGi/GNgASGZW1FJHoq4tiorqsSsFI
	eY/gFd2DVvKwCVjpS+Jg3Std0CPRwyCUyuODUz5nJ/U9Xc4QXEHu1cXeBloP/dIb0Q4NI7IczMS
	AS1/VTsTLOonBfgA3EZoBRYVXYfgxjkeBols1Pkbsf4kmS+EK2zb4hZsn5ZY5GKMgFJ8Z3/NKCg
	xle/9yPUrK+ZIWudwdZbcxiE5vyiS6oRVoMLscx7Ne+zUKuBzrapqYyU6mnn3NrmNl0B9CFC0bi
	bHHG0nYRKWBOHHIkpBOAYEnCtGvBxU7QGGteGO63kHNMGEsSpm3Z/s1r2TpXw5oPGCvmHz1xCnc
	vl70kZ9eKjqQMLlrkxAIyZPyqIP+eA==
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b659dc869fmr42860117b3.3.1796586214413;
        Sun, 06 Dec 2026 11:43:34 -0800 (PST)
Received: from pop-os.UNKNOWN ([107.205.52.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db6867sm36184407b3.33.2026.12.06.11.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:43:34 -0800 (PST)
From: Kevin Joyce <emujoyce@gmail.com>
To: Zamiul Rashid <zamiulrashid1@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Kevin Joyce <emujoyce@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] HID: compx: add battery reporting for Compx 2.4 GHz receivers
Date: Sun,  6 Dec 2026 14:41:18 -0500
Message-ID: <20261206194313.54472-1-emujoyce@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-compx-keychron-battery-v1-1-d5210d82dd67@gmail.com>
References: <20261201-compx-keychron-battery-v1-1-d5210d82dd67@gmail.com>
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

Hi Zamiul, Jiri, Benjamin,

Funny coincidence: I submitted an unrelated patch adding
drivers/hid/hid-compx.c and CONFIG_HID_COMPX just three minutes before
this series [1].

Looking at both patches, we are targeting two different CompX hardware
families and protocols:

  - This patch: Telink-based CompX 248a:5b2f ("SSCYPL Wireless-Receiver"),
    using Feature report 0x0c (cmd 0x20, SET_REPORT + GET_REPORT).
  - My patch: Areson/CompX 25a7:fa09 / 25a7:fa0a dual-mode mice
    (Redragon M801P-RGB), using 17-byte checksummed Feature report 0x08
    requests + Input report 0x09 replies (cmds 0x03/0x04).

Jiri, Benjamin: how would you prefer we handle the naming overlap? I am
happy to either rename mine (e.g. hid-compx-25a7 or similar) or
coordinate with Zamiul on a single hid-compx.c that dispatches by
device/protocol via driver_data.

[1] https://lore.kernel.org/r/20261201041210.435540-1-emujoyce@gmail.com

Thanks,
Kevin
