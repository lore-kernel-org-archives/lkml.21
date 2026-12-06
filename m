Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598123;
	b=aQFx3l0MhV+jtjHbnpnTdXLuHcVykz6GAxWqW1D+xB0rXKsx4m1ur2O5AF5fpbbSxIX1
	 hrSSQ4vets2+QtJ0blLjM/R8AteSMeNaB+h1G5s69fF37H8clOMuE+S27v8e336W+brbc
	 O1R9iGpw+aYMEGhDg1hqMe26wUs66B8kSu7GKSnOXQXrI50754/IKclXLQIxmhkkb/UPD
	 YF9qQjamDPL6/mPsxwjKtzcBQUYuvaramZX57UhI+/A9JZbRpRx+AXmBfhbUgGhNT29PP
	 wjXtjIP5D9w7SlU+zNcXvfIXDyoSTAsiIt2rCz3oVVmoOJxvrOTQyaJdRCZOuKOHYyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Mozilla-Identity-Key:
	 X-Mozilla-Account-Key;
	bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
	b=09DnmAE0DzREZiNfD8RENICxO6RiJH9MKawuCptx+qLUx/5udGqNpcROt5cblEU6i8eO
	 pcr1YKW+eAVexAAJYP5IWpbDdhL2Yept6zqd3o9KAb+5rEHQzglXPSvQA17mR9pxs2akN
	 ZvNcKnm0T/gGoQxEnnjXg9ptKRLDUkQcUhYupEizp53yN2y6j/J+7F6RzCUi5HpVfcAgk
	 hRfKBeN8Xnt8dhUEyhkxnwW0VMbhsFYTft0I1pY/FDfYRfVqikCT5K3l7Y8R7zvlIceUW
	 /EWNArdgKZz3+5WrpLnr+QTGjhZE3OVOrxDfaecuOCYMn/B7kAgjsB6ZnivI0PlAcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BChrScDG;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037D2606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BChrScDG
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so6256988c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598122; x=1797202922; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
        b=BChrScDGUyrP/R0yYTDHGHsmJPazW/sK2iOJW2pggVng3TJWSJ95R/IpyW1f8MX5hQ
         yuU8n4cRsjP5V7QFwF3bGSHKVxxMwnzL/lQ0Bgtaq0TW+Vc7Eqgaw+I8pxlflVY7zKTo
         bBPTB+nI3qhbkceAojGQ/5UPHIMJElWKK+r4Ww8zFagOj0xv/McuVaUfdOfVbbj9aau8
         F95QlVo3HVuiWokA/rSSvKy2xNPsNqUG17MC8hrcH+3huxek7Pw/BXrMz28zAzvNks/Y
         1ww/CBQWwE4h/kNTv5czd7y5q3zCs0nNY8tHEBy0kemrNSBkaOGReN+WQWSGyTBHH/XX
         sSEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598122; x=1797202922;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
        b=vdU2sJALMquQqals7XO7X61ogpyqsuF0742HEw9PR71mgI8NFIJmQ62mqqfBn9hUeZ
         HEIbF/HLxQSzxRfSilPJJ8T+mrOoUACauxVa8YW/JiP9TGi9DYzJA/Crzsvk80JvLCGs
         cDOpFStpK6CtQbf9/OYnCr3yONuApSZ4W1iv/+FLBPj5ugf2DUZquPUAlIwiIEhSeXZW
         D1m/7tmRDNX6wAoSxBf1elj/wuQgDLiXQjn46Z5zzfVW0nkpcsac3UXESQWLByF2WbDi
         7d1OZ/S/0ZLcxsA/LtYK7jVzvy56D9nKKbOH5127UIxF2FhJ2c7n/2E7Dl2hjrVuRTIF
         UYTA==
X-Forwarded-Encrypted: i=1; AL+hErFIlB2ZRcGQ7W3i1LKjy+1I0F+MVgB00P2jQIzIrnsJ8E/skuJitXRUpqsIDV0CxbiG9v83DshBK11RdEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ffd9ojfBg3GaqJ9egA0P6UakCJpMFakZliXR0Ywred+8aNqDr
	4yiLvMHmRXvYE2Cy2+l0Pp+8GQPYUxw+yA9m8DeKqlTyvafy4HkKLa2Y
X-Gm-Gg: AZFdTZcpDnVzL3nlvV3TTyPCieWA7l31BQ0SnsnnAQt346ngwa7pe3yrGzbIW23OPkR
	vAQ4CrapH9Q7Gdi8YcBqyYm8yh+GJCitOiAHiLuyYe5LJT38pYCn0P1YrM71ib1IPnlps5MPSnd
	P4bLmVBVxtzA8g+KfI8II8Zhy5WQahSdcFOWyNTp0girftfzS5/WRQqYns0RYtqy+nP+ki/EJjT
	tUo57PmkSG+YWDoPuH6DeI7E8MaLXqG0noA3mi1kZ2LV+6lK7bzzFW3EVtTw1qrAIHSsqtQniqH
	bbQ4NOvw1ekyk83FpDTUDQCHq0UE6LAoTxU6w3M4cpQFCTSqgpg+OsvNc1jmt4sGdl7AtXri5mj
	PIPpH4MzuxoeZIkpn8ERI1o+lyXqsnCxStnQrkoe+7zT831MPcV5CFv2uTKbQxHP/nwHKZEW/lq
	cNtfp5O3ArCTNJqcRqE+Hz7m7XZqnTme8IJE51ehyl5n3BJNu3RvlitY/i7vGzZwBAGjiXZYSaJ
	6FTwyd2+viBQgxIkXGaVu9pakbk3qZDi85FpduJRp8VEUJXpt95iHXU+SH+MTwBnxmc6x7kSjaI
	iAIQWYIWmaVY/7+q3cJvQUFNPc7JSJxmhrp0fcrtUNGTjAJ8/W3+5bFC77kdxV92CsGKtfP5wly
	h+hyrD1+pVg==
X-Received: by 2002:a05:7022:7f0e:b0:1b3:b3de:9232 with SMTP id a92af1059eb24-1b5d70ccbdcmr8339329c88.9.1796598121943;
        Sun, 06 Dec 2026 15:02:01 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm29302439c88.9.2026.12.06.15.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:02:01 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 06 Dec 2026 14:57:28 -0800
Message-ID: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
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
X-Mozilla-Identity-Key: id1
X-Mozilla-Account-Key: account1

I'm resending just the cover letter to fix the threading. Thunderbird
changed its Message-ID on send; patches 1/4 to 4/4 are unchanged.
