Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870540;
	b=R+NDS6YIx9B1jGTmIkNgXPVuHREWbiPJcVT255AY1b4kUq6DVKsLhP8fQu3Vjum22Thk
	 XSNmWhE4jCh3pFGuXFlFK8ksG97wNZJT3rXRqktILPRexf983oAAxHb4KvQDVP1/UOXYU
	 jLsjOy62Pf5iv1zkPYid8ejG4mPanXE3C5mmPSBeW9QmO3eBiDJv18GNq85WE8JvFcOf1
	 /AcvhMZitHP4+Ed4TxNzFsUTB6KdRvyN4100yP8GDG445E2queYW/VhCfIXFeZUw/5Di2
	 mjZlSam0KOHM613PTp4WmIVSPIQ5YHDhZL52Zpg4HH8aAjubVASQ2Q4pIiFQbVh/j3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
	b=gbst6AP+bsnv58MMPzUapqX8fMD8RoXM8rplj9yFB/i9A4mjpTxENItWl99pw5C/AUxd
	 OpPRC1PMfR/dQuvPoQOdzh+643T0soLfFDAux6m30XYzQy8MsB8tkmocHBg6zmFI2Aroc
	 TJQ+fAPBJ2sS9rZEDaSWY8wxLQbCuvEl9dfyjY4PrEZlpgEqVzF8zp3StP58Fd+/7QWXM
	 kgpyhLkyvUDSCM3XRAqdFDRpO+VTfI9N0yVlrVngkPymy2cOV/bQMFU7QLGGsudth1PNI
	 ZhE828ujGnIoID/YAO+dEH8YqjounsBrRZqUROw7TEET/9/H7rVZC1Qv7HxGwPL5Low==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvSDTMVY;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54472606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54472606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvSDTMVY
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5607be82928so15241741cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870539; x=1798475339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
        b=cvSDTMVYIPjoa/Di1uV9wZDfW0X9gcbahuJbY9s1qyLAgI+gfHFEcphT8uUYo/7Y60
         8reNfDXfRlv3AcGFyaeGBZ7kizhm0nZeh+quDDBA7YoJ0aogdYN3jnFWC4MbpuqWKYUW
         JzxFfIyhyxIeOs8Pne1TYFmawT3qY72tnaY7yRah5rRDD6IAX0p5cNuC3tH4eT/xlP+3
         N2aRHNjni3f9LofoCcAIHy7AZEJ9u7Ya0U9vXQvOfVjXe2aRqy+SGqhRKuoOY2PsrGIl
         DFMFpiVsrbBOPEUAdYfZymBLpta7c1WDM2aU2YGfWGZnD4YKfhOyKyA+c2xz84Rx1fyC
         T++Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870539; x=1798475339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oa7K89jo5dlw6oWoYKpCkufoAkzQpVZBmqeYb7qw9lQ=;
        b=NDdWnFLbHDQ6Ud11hhbfbDARc9ti0pVk8Ts+awnThuu4vAN22hmkYbjEQp2RuGkSYV
         FecihIw/6b26N1/rfKut4jRBs3hdXQFW11Lv8DamHeLK8f/uEmmxc7lFte8jSOCw0cCd
         ETV76LmM15ksZU7vDJYQLJJeX8uuHGkRcNtMWbzp5GYnnzP43Cb7a8J5lCyb8Sq8d845
         PCdU5fA4T2ifkcch4OI38Vog+ssunN1MHqPftd6A4K3ietGRwU4p2LiPFMLSjNW5EXO7
         AzhEbAzJD89lgDcycZdRUj4f4I12JuxaRZNdmZ3ll0QRmDuFsT94qx46paRsRAg9H+rj
         PKRw==
X-Forwarded-Encrypted: i=1; AL+hErFdXEeo6AUySaHfvCmDVTyp1rARP9U6BgATRMsr/sNdqZOfu046LvGU7qi1TR1Lkt8cZgmUhbG4Ea8cAB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx+/W/4zpytyat+lfBAoxVAdSKpmvoolr77JoaRC2eX3mtR/+I
	33trG5CkkGPdo6gJ/MWjrZXrgj6NFxnZmlDFqpaRC0/Xyityth84A8kw
X-Gm-Gg: AZFdTZdMBlb+b+JaEzEhTzsc+gmorLHOCWgKM5P1tjhJQLmmzqDQxsK8dHCsURo5auG
	OynFsCixkljScflPmJXLwKIqFAI/e2Nr2lDvLpVuIs/y+ki8MFEKPbZni09Y9QzTP4Hnd1kARcR
	rXlhYy4NWofGrpqRJkocS5EmCAZsJmdo3orhslhXQD53yYGStChgD2z9UVnAu1CONev7gJ5Q6I2
	qxX7tcY3KV7kOKe88S9FhBhL+FFOhCAlwASDVtLJvRQpQnCCXoEqXz/eRxAyAOX5IAnAKCIEyJf
	USMUvwR7Tgn4ifeAKe4pW3fGMuZX6iH3yvrYk5FIQM1bwoGa6Tl/mDgLNIz4FQmbEgi7WudwajN
	9l8tZoDOBIQzx3YJmyTrPGKrRqYTCnl09fIjUCGy34hP+RhhGG73V/JmN6E2hlIWZS7lc5E+zFl
	3V4m0ZA4HgLYWbTi4O5W8ie1tSgEJpYhIe92sKCr6G2mXM7uPwadqJpzZuMk3DiREogb22aDK2D
	RbGUTJYiryzmvFtQcMFxRUvP/vHOulh/R4CTrN2sSVayuRvrFgkvXRI1q83y1v0YZCTQYH5zs5s
	1yO+iZFnTwB7giCWIM9lpbpTO/BcdoAqCfuM5J3XkJCQ/8ifrsjtr5MeIdO5BCH2Sj0QT2TZIav
	RRv9YZvzrYAj+qj4fpUstmpAy09E/pg==
X-Received: by 2002:a05:622a:5c15:b0:537:af99:b562 with SMTP id d75a77b69052e-5606c4987damr113258131cf.47.1797870539184;
        Mon, 21 Dec 2026 08:28:59 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560813f7c3csm25805931cf.28.2026.12.21.08.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:28:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: ibmvmc: serialize VMC_IOCTL_SETHMCID
Date: Mon, 21 Dec 2026 16:28:51 +0000
Message-ID: <20261221162853.16310-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122100-elliptic-mandarin-fa67@gregkh>
References: <2026122100-elliptic-mandarin-fa67@gregkh>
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

Very sorry about that. Please do not apply this patch.

I have also followed up on all my other recent submissions
asking maintainers not to apply them.

Thanks,
Yifei
