Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093519;
	b=QGtPsWLVIrvLzql6A/HkP+EWtufXLTPfiaYgAeptgD5oHbQDsm8yxEeeXda3ZogLTrdf
	 MsFZANT0HJ5Xz+Vxj+HfxNN3OM0F1VIXswVv5Sx46zx7at93bU9kAfPW4S/OpWlSBKoB+
	 YWs/nnHQHTcMl3s/As2whhKPA3sm0Dg6nvCjsWOxZbnXI0kPy7/+ZeWwJtDpjf/0GkPkI
	 6WrKh+heWmLpBRI5VQlb2bkZLiuoycSFv2edwFzFQ/v7+PU28wTGJFtoNsMYlR2cFKVBa
	 eoGurlHPJvHimeo8RRyTMDMdp6RPp9itCeX+OFribyxExyXLrUodrNhQ2x0gv6GvCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	b=isMfysomuuKyw/VQIbGt+Mnxzn4SE/PT94WnP/NwEWoHAK93EcZDXLcgYPyYZDBXzpaI
	 cH0BRyJ9qa4H8QmahU3fjPq84/RIjbBFR4dxPnRPLUz7+taD7HXkSFUqI7Hcef/nQu6EN
	 RdrrE9EWA8ESXepb8E40ecBpTXhU7uRkG8skVZ0W9rfvDpfUglBIjECjc1HP5nwGu0eWq
	 vCRIWu0bSFetcYNW9uPRljf9fO6qXhUqCe+j3eHNm59YYqqgl8XRO1tlhyKbYelGV0/Y7
	 Tfz0vCcRGAHcxCqvPgsRizCq1/G5rSFXLAi2vSNqWKRd9NxoMBLVBktZQ+IpjKOBoTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QMRSvfQ8;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D54606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QMRSvfQ8
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C03EB3F46A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796093511;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=QMRSvfQ8VJ834/EGQN2SKK6slaEkqFDoWQOaY3rsUjvaF9qRCDS3cFjjd/c60vRJ6
	 ag6HZA5Lqkw8g/IJwFm3iatDg8txDLyI15gS7fO4SNL5HcmzGUkmib+c3K9FdFf8Zg
	 kSe3KYxu0sUNOaEoBt98uvIpbnU2V7EdVMomZXXpJaYiwOzPFdn6SQZ0PYiXBakoAJ
	 AlyNgghdQs/BQKkdnUaLT3ZsATcq6Dq2w6mSTSm6JWSsiaoNA1LyBB2JsC2O7o7lkO
	 ENv7soudq4UD+n3yOCFjwt1UZCgXWomF4EZsgXAGKVq0jgGRAij6Ymj+tyYIbaz6LJ
	 wsZuMovgzk1TpQbnRNHvdgFRuR+wyq8fyW+KilO4aF7ZdmHsmtnInQjCAFux5lA9+w
	 X0iF6MwTCL7z9WGFTrh6JN20V/cr3CFftSpGGyw4gVN4hmAxdYMwLF4bFPenXIKT5a
	 8g7J0JQGfLcPTVwbnlZ4GFFYTk+S1j2oeH54c6psG4H6oeBAudqfTLvCQSpvnCJ7yM
	 FAG3QepBvN1JI/XPZsGAOPXQFqXajAcV59qhgKdSzbSFmblEbEn1J713EudozGZm/m
	 3VAiiFz+tSt17G5NORQ3aCQrXX4GXYnBnOsdVbQZe5dTxZtH7iheE4XPR1DRpTQfKr
	 fzcsYtD0JIYMaZeBh7pGHbMg=
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bd9c977081so668489b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:51:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093510; x=1796698310;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
        b=tyUnKtJbjgZLWHUnKFV0YmscTqEeIJFeECVVsZbwR04YESXGOOpwxaFZ8JuKRUq6gS
         XGKzFkZNNGLnrY4LHIn7TR+iL209ID6fcVrQmd1FJwSY12rpARSdInv/FxGdNmEREcZ/
         ysRfDIYZYqVMh3dGXIvWVPVYbfB/HQwbYCItK8fBtwOC3lG12Fl4YHSmYhJ4t7hvoJ1M
         TyDT2oP6cg0jDeuovjgQN2kl2R346yB+BDeB8n+2v3zCtfuOUGWE8cfkRJc+x2D/wzOM
         hw/8uHRTfy4/fti3NY7qBqI6QrB5evn8SqyTOJiqBJNky0eXCyEwO16XOHtuxSvqk3ZL
         a01A==
X-Forwarded-Encrypted: i=1; AL+hErG7F9NWOHS3E2qbMn6+zQTd8m7vvCyltwkpX4LcuRGMtRLky4RNZmst2tNH9DBTamk7VWjXjycSIyG1ZRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u6v1zAuccLSP1VWzsp3kbyQ9xhhhexszPWrarG0kBVvT1UFOa
	cw0jRSdb+JSdgkoUUAdP/UbLhvKAJh63ONNMBWIZnZbqVxqsAEpsgrFTCfIQTn0Pe9fkGghBMzC
	faiYFwc+UllMtBDI387OxuyfPhpnS7C9REKwaJGnHRAKXmaIZ4nZVC5r54+E81x2gMl28LzXosC
	uiditkwA==
X-Gm-Gg: AZFdTZegH06PKqN8gCaqOohFPbO+sszJ2Mgqf3oMcC1VnauNREoAuyht0Bn6BxCiJjE
	WVL75yR4PAtBjfzQLCdZmi9QJybNBjHieIcHdjygSLnmWpmlnN9ukSnvdfkUx9H+AsdeaJ5aprR
	FkmqTLYVvbfHSWo1eUPowytzmcjQme1B4dMetP0yGh0Q1ceVnHjWxAPwQDBw9f/qi6BTIP7Wuf7
	Y/R9g/yeD8+hwU5CMpzxfmSmwCOS2lnYe4Bizeyd8NEkZZwXeXdSA6/hYtYJCXvNdFwqN+4gYT9
	oLFC8iitWhdzctFpAnKU4u8qLnPeB35QcRA6ItjV6kDpdfvUWmhTWe8aFTXECIBmnAWiE9dWJGm
	5fen5rC2W/ciILvlgbC16mO+UzTOyr3eVlwdiwamMsgo49lyusYzorOd5U35gqBRa6UKqQ8jgGq
	raeiu+QPDtsxFO+AHMxP6jBk9CGfgTnDtffbrHPIlkRMi7DAxKBPvvD8t8czE10rB6J9lGWIYZc
	mrZLYXkUfYFLZXZ2td07C2eXjyu1LNVNXK1Bq6Zyad+oGK+GTNiqIMq4dXpUSVBM7XUMh5xsEg=
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039825ad.1.1796093509858;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039535ad.1.1796093509508;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-1baa-88e6-1509-5771.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:1baa:88e6:1509:5771])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f06c02a92esm155076765ad.40.2026.11.30.18.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Date: Tue, 1 Dec 2026 10:51:47 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Daniel Baker <dan@djacu.dev>
Cc: chandrashekar.devegowda@intel.com, kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com, marcel@holtmann.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Bluetooth: btintel_pcie: guard debug dump before hdev
 setup
Message-ID: <aw42Q0adEhZIrCAl@an-XPS-15-9520>
References: <20261013125241.1230408-1-an.wu@canonical.com>
 <20261130030710.1124364-1-dan@djacu.dev>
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
In-Reply-To: <20261130030710.1124364-1-dan@djacu.dev>

Hi Daniel
    Thanks for the thorough testing, much appreciated.

BR
    An
