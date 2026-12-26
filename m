Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305861;
	b=tpT+zi11JT65oHkuAPE2Jp0SrRGNSBFny3CUNXypkfZWyXmSPt1o7HOAhpEc8LTaluND
	 EcTYRN/pOPcBntFsp6mra2s+9r+dC88JT1CioyzFKLG1dw4YCRUyBKHxFal4HMOvR0nBV
	 Zfsa1VZdMF4/l7tCGL54BtnUAAaYShp0l3LQliUs8Pjw6c+I/kevNd14Qd98GxHGrSr9Q
	 KyJDQUkJonQFlIcvxIxAayabkf3A/GQc/ypAAWwzh5uN0nc2xGL1GehrGsUfaYuPL9tM7
	 KrEmV0bqVSQk5+Yudqn0cb96eG9ky80iPQtnPMTH8ZwstSBFWuoMed3tr4Bttq3/nAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
	b=ZsnkIlrccqRbXWfV4zBpAIrOwq0VQok5RJqFcQS/3l2NWlgrFr7voDIpzWaun+c9NLoy
	 VSTOZBhVHKocQ9dhY03ClpdHw7ZsGG6laI5AR9HeGRkoGSh05QBayUBC7w/uT9IsY9/XH
	 +ba+j0oFmwBM/Sd7C0HLQLHP+tt/m+LYcnxrqMTP8xiCWpseJLeWEDQ43PUY8TD211xhH
	 hr+Whu9Ox36lDkusRL3SrqrLktnYAE2M7WIqXpWI3lATsWyEDT8vgvOePFzJS73rDKcjB
	 XPNLjyrf1KkLA7Vp2qkUWo5xQAkHW0yAlWLwR74qCLMey/jL4Ake8Ojgc9ugsAmgPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tFSK+e6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D5C606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tFSK+e6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso6860047eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305860; x=1798910660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
        b=0tFSK+e6sadR1HZijEOeI2k4eRHbFBoTL20QubDG391QV2ZLOwBexzFPWUvaGZvrWW
         yOp+5ae5IshUQ+l8bhAiWQUKrzitHPlM2kl4ZlDGKyBvdKgKJBxR9XCKrflVuHqv3C3k
         0zkhYD5KcILAp+ojwPr1WdYsYK2lR2NbvLq5KN++A+1+2DHSky9mybbIIe05U0iCOrJ0
         ltI3T5cDYMpbS2MhmtMGvOpbaYuNN24qDpYwnGE01awZ7PNyY29EuwdVZBOis8pEsPG3
         oZOCsBkAxOHVtB7h/AQWxLjRph8MbKpfevLUxMqOWWqVE5rO1WuCDaCJcye17DxtvRWd
         Tlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305860; x=1798910660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
        b=0Qtpke7tnYxy5jpgp392hVr6SP1fiDNfQOIeOdyUt+rZYlD9+jW43P56k+N7w7XS7v
         y09vqGBgBxYiE1v5ORnRjSJueBAg8KQ7/wyy5k9erxWBonzbHwxEnnOI9SKykWxDVl8R
         4wFJoqNxcfRLMcAZ60uR8Ceo3paBz0FbRTRGrRXkjZKATe5lcuj49xePJ1UAxvlZzITr
         aqzVgXCT4F9AXc0e5OdSSRBplUqWL8I+h0/lGpqdrMh7wOQMpL1dACA++R711ki8JqkM
         bCDJBT5i35fIlIwBe/PIoYq5hQNI+z/JgOyG96WCNLck9FgBuz//qeYF5h4qsjnn5bTP
         6wsQ==
X-Forwarded-Encrypted: i=1; AL+hErEDmfvtbsAqqftDCaQ7nb8mEl4u/R1BPN8ng+p4eK98zkPXO7OX1XvlkeQuuMyCkfn56CYyYaR2QEf5WH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvJlrpACGOWTnS7TUYSMd2sOEP+qKBLDUMarXysIj1vmWsTPT1
	D9Bp4k5BBhZ/VCq2w4mbIazSlN9VWW1fqseul7BbqgCzK8QanB9fs8OeR5vPl1X6
X-Gm-Gg: AZFdTZcdwFfFKUZR+7bbXkxRieDaAKwMl0V2TSHlqOO86pCpjY+77ErqbyS0PmtwyRe
	4veDnvC6fFoX61vihHIy/N7kcLprivA8zKM63AeqGi9pw/So3eiH8RNU9Gr5IQhXexhm13P4jH1
	McVBjNAxJBgZ7m14rDdA2u7cOmTifacF5VC2iqdtN3I7aktYaXnYtbt9HPO7E+wXctwLBeNMk5r
	dmPnGshHb6QQTk5Wcuw4MkEG9vLIbqVtn3Ou8F5DofMq4MwFhgwsj9qpsGXtG5a7uYGV0qxomOf
	1vGsvnSFWwHyG352Ne4mY3puhSseVelftpSHNPQ1KST9VIxCLihWCm653ylLN5p5MNywOWUB2Dc
	HPUXvTq0aSKF4pZLkBH3vWjFYBaZNjuRCSGNpIff8o40QV/8Una6Y7gmAdNDN+ppqDV1dTH76mt
	FZ2WFEp1ZvzTeyRlXXb5rBMIeZCnbvXz2ZxWdeQlhbppa+8P2s/TYM4PJYvs1+Fzgut6zZM05q9
	gvKnT7JZVNXU5NFVtyPSnZ0dCi4LEimiusIAVGfzruFCJCVSm4d1AHiB1UnHYNyCPP5pnmfyooz
	8VISBHnUddpEOPlsnGsCBfigP8fsfq6egMUiY/GZnrX3t4cgsOwxjY6xuKohitfVq/nx2CULymq
	MoxerFFFv49cO2jiSw+RhF6f8O17eG04KYTyht24F01GlMPDM9g==
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr13957852c88.19.1798305860115;
        Sat, 26 Dec 2026 09:24:20 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm71412900c88.0.2026.12.26.09.24.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:24:19 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: mattst88@gmail.com,
	linmag7@gmail.com
Cc: linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] alpha: use min() in tsunami_console_data_log()
Date: Sat, 26 Dec 2026 22:53:58 +0530
Message-ID: <20261226172413.4783-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261104150328.33387-1-sinha.aryan03@gmail.com>
References: <20261104150328.33387-1-sinha.aryan03@gmail.com>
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

Hi Matt, Magnus,

Gentle ping on this one, it is there on the list from 4th November and I did
not get any reply on it. It fixes a warning which was reported by the kernel
test robot.

It is still applying fine on next-20261221. Can you please have a look when
you are free? Thanks & enjoy the weekend.

Thanks,
Aryan
