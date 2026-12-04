Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413411;
	b=egBHcKbipdHu1kkwYB4QOD07zW5BZriaGw9tXWaZFW1OLTSIaN2GijEtEZ3rYSahdzcT
	 fAPguGIyJECbYjmFS6/uuBzk6F1aO8WCLoopGqsEnlcykr0FNgb/HBgar6lJm78h9d8TV
	 E2pvs+thR7F27amYmQ8eWH777Y/cblfF92H3yslC56MzOQEX5EDJ4JMdszOkyCoPjileE
	 Qay/0LHqlvKamFDS93UZKQbLDk03JleKjQaN+mU14/knGOZV0AzK+YPqLvI3Zp+bS24tq
	 vpaYmoruDRO6Y6XZOpX3jELhG/hP7j21fLF+bD9Mbd4LO85i6QlehYemaAyXObl7X8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=QA3mF8LbMQ/g/ap4dKdvbpxuAhZMO16PoXAZ1gvzmOd+GbJsHsyaVyQ31/QooAYLIQUb
	 /uiATX+y3+F3vxhqTmDb4pi0OzidV7NyL71kskBKstZGd+iYUAh5IOyhKB7t+ckZN0QYE
	 s09oVasCREBdipxlXGjJBrgXvHt1lf9J5FC0OT+LFrdv8H8xzpr6K7L8idFifakTFZVQM
	 lA7ahuq7UGcNC+r08dDtN0/V0depkQq1elJt5OWVzOhlvd00fZ+B2WE0LGf11NNZlldV7
	 qSXFKR5Q5obo+Islz/D2ZsbX0G3aKHopYc1tmQdx94utI+9jz/4SeiMhPeaG/n+UJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC0A606A690
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC0A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e1934so1426261eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=mp3HIlbufY8eIAQOFU9PQOUzKgDzyX7bae4A/KSlWK1XKWVkGV6KmJbJiCayCPDMcm
         vUbRZQggaY2H4cEaO1/KSPPj0TtWBucXUaksRAS9gInXrcHfXlnn6YRCfrJ7W/wts/uX
         Uapn6a+VeJ7SMQu6LorbqGn/Wq9ou5AvLgjmmC9fsb7Vxc25GCkBpyWhjZ1pmfKhsJqz
         gxjw1tnakcEn6PjaoWcODm3NsILueh4el3N+hrvSJjIYJ67RxjaTN/AHjL2D5qqkE95h
         tiJ94rqraVQnTPILr2tRWfSLnUvEayuEd4U/px9pz+tkZIpIM5esBO/EAU7W2WkDRDCe
         PVXA==
X-Forwarded-Encrypted: i=1; AL+hErEhF+Lvht8xjfNbIJBmfp4C4fJGVrjlAvlLPOKNTJ6ItSUSqPVwzyAFsQbssbCJlmGDcx+m6HvnO/Oq3gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELUKP0zmXyidkIihfNKmtlJBI60aZCh2hs6/RMhWKO5XYoUTzh
	WHUgXLr+Yzb/61vx4GaAKOr762WtuM3u/RgIXO9HUAd7FZdyEqXHN6M=
X-Gm-Gg: AZFdTZdNSECZtD7Oe46P+KALEETo77h4AWLajoZK4VROVBHeQPjMT2A8Xux7rwyT3J3
	Jontv0PlxkRCe4E2UGpd5yaSy06iy5BPJZvahgb4NIWrtD5htpmv4xo0onKusF83+X8YNCBmriF
	d/vEzWPvFCb3umX60T4ZGbAbnlhKnZbNC2dxjYoLQkhrJ4ercvpQQRliDXHsgjZteKE66qANy5E
	dMf2cbO6mFYqgdBx9U7eOKQ6JKrrIfIu/uvSWZC7qjbiO5i3/BeDBvSefZdLQdmB5tfbDpFXpwR
	4AJ7EX2urcSllzx7N9NGkOhcse0RG7n1oRLaLMT7FQHBp5vxJcEFoWSJX+BoANfur2trK825bWu
	Al66qwya2ov0RlL+S2hRHQOsSezeR1bCFBfWnxOEihW+dfqxo947YhXie2tFXp8kPJDMYxnh11T
	Y+gEQn1u49is4xTt+PEZeHzQBJBD6QIdTrVt/zfjkQavD4yHQMtRhnMHlnre1nYBCMgq8IQphWJ
	rTM3EXLizbjZecpW8MAg8mybxsAIOBrpo90ZJAC0oDy4WIqFuh6PeQDfz4mmbUPg/pHS4vAwtIr
	MdHKYogqpykrJjXBcScC220VYg9kQzPW6Rqhdeylp6lusHnCrUOgmWonroSfuQ==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

