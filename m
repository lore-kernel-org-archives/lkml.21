Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785313;
	b=bBqv4Jk1rLV9PQYurZ0iyct6r84w30J+dCv9mMQTSQOrxZv0YJF8NCVYT/wFGdbjlQM7
	 voRmWfEtdYHHDUowksH98yzounE4d3QCDxc44PeEOzft/6wJ8Vyjkm/nMDRONG/ADHpsX
	 h9PHxzujjHivloplSB7plkaMK+hfGVwKE2uFik2cLqAqQNRfsh3P6IFhPEb+CTvJlJLdi
	 ezsv9r1W3zbedqI6q8pPXK/Mp/qnKe+qt7bCk/iWCU0ePaitWkXYLycvEODeidSIaeHt4
	 km2aNLl9PDsKGX+S0BikybnxdfH1Lkj9Xqu7CmGqCKfwE0GUNYcONs+ACoMCgw7ATAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
	b=ab36GGnkhDrv0q2JUsaPMmWfRE4ZKW3Nj5Tg2uEHDYDYNBNZxcORhjwhNbQmiKY+MXvZ
	 oNbeWur9hsFprXBs7DM524w1H0bCu2h3vdP4mvAn0wJjgj8xaRpNZaRiFbSkFmLwChcyR
	 ehrNokbb4aNUISESNrHNGPeJEb77GsQGIDcUM+JypIQ6ukAsCxL2koIc9r95GGpG5ugP3
	 XZUts8g6gtnfz/nEYb+Xw9WcfDGiGQjmLC9ZMZjApT1BXEtl2WaG5gYGyZEczFakwf9W1
	 tJfOZPzYwfDaRMlXwOmAXjB530gP79nQjZpAVue4GfOcMkKV5dHomUce46clFXa5bBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLmuqH5I;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED5606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLmuqH5I
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so309455b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785312; x=1797390112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=XLmuqH5IwDBNgLjy2yhW3FZnG/LPhdhMvmHq0GoFy7T8rizKpYNHVWe640yT4/Xfgm
         v9YYSLWFIfaNPOXUPUzGTQ7KvFRrfSwcs/RZV1lOnRK/g3b5aeg+t8p8Z9QsbUHrEgHd
         daNUSM75+2m/mnpzj00E/OzDkEBnQW5e46LEiCLwLw5CLDkJ02Bf0PfdvdGi3fex2kB7
         rLRBSZQlrk1G+ODLlSP2WEIYJ03Ui3Vgnkfkae59+4VyvtWnebMUc3J5Dui3pTvKxzJL
         L+c1M9uwXc8adEKxhjih9lSiEeN4jmC0Cf+R61qPFHIYXtYurY5HJd4U6plv87WMzQ0S
         XNaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785312; x=1797390112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=k5jYiLGW2DNvU1DjMGQcijjvFl3Z6GBMM22fPENgMMPLOtKBLl3vOwOHjqEQcUXjuk
         OgFFR1dqptXKGvobxdBlAWrUlkAlFSKzl5obINVKSTUdGsCSdyhGDpqdwrRRw5LWhz5D
         /jBU29XaL/swK7+c6gWlpB0I3TBVQua19YpJA/aYoE9POXyUAwg6FRpgyihIsq5Z6w/Y
         anocIx3hjhXr6yAeE9L5OQS/TH0U991CpcLPTqtg32QJb7WW8GaGOrQHnSPcGuVW7vm4
         P04mckydrjLhBNPhphmEQlbTJVBGyqtu0M29MpkazatQ4Kk8d0HNTMfmH+yGrh9o/e21
         DjIw==
X-Forwarded-Encrypted: i=1; AL+hErFRFqUF70fuOcN8MUIFzffRyG1GVzuskz/TFJy93Njr1m5zhc0gfPFcqu7TnTvO6Act4uQvmjQoQSXPe5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRNw6E24Y8i9ZnplbXSfyOG64B9NPuUZwpssE7Pt6fguLr/hHK
	fNISz9ySqK5nPREXyAUC9Nsn3XIBZAIMGEdaiUDCeLX7eBtPGMH6lT6X
X-Gm-Gg: AZFdTZd4tabnKu4P+feyDx1+aubFO6RaPaB8An4+TJOBVP0JgfBP3oBTou3ecNoFlnb
	3WH8SWeBAFGIj8LKyX/psHHPk0QOpr+8ZtU8Q0PH9S9KtqV/LpF3oWISC9dXphL/BfDLs88+M4m
	6MZ/Kjcote3TjiC9H4yRQUBk7ogoE/CPCLQLtS06/foOS7f5YsgsJyn8koHlnBrPW809Ra8/GFO
	TZFXtja70SdGkb413keMv0k6C3lgndecJzwy99EQIgAwEOgkir4T38+K8zjMDVwJfMBDvb9Qyz7
	HCSGMEp4mlCp5q8d1Sno3cqRwYZ5Ksj2Qn7mxUDdmH2mn5IkBDo2gcViSLXbggkYS0xW6wNX7GY
	PmbPbB/7n3Ln12VYbjLQIx/EZTXYnF1VVJpihvj4OAemfk8coXQOw4FLe/cusJoFilREvT4K2s/
	zP9QsZb3bA4Mm+lPyL7mPRHopw0+iQVY346yeKlyLH8yaOBxXeaaQHr7gGrInneLWwUgQRq3wek
	x1T4IHhvE3vE02gjkPdeNQcvpHmOffQwjoYrt0VevTfdxTFFXhkJAitsaO1gNmFi/DRrIRKmx/8
	ErC/9KF7kvt9DxKXniSiFUjPYqpITXP836cnuut/
X-Received: by 2002:a05:6a00:1898:b0:8e1:40a4:f0ec with SMTP id d2e1a72fcca58-8e5001a581emr1717277b3a.42.1796785312560;
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm699845b3a.36.2026.12.08.19.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:43 +0800
Message-ID: <20261209030143.222966-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105431.EV1q0XES@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261208090233.214120-1-shanshanzhang711@gmail.com> <20261208105431.EV1q0XES@linutronix.de>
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

On 2026-12-08 11:54:31 [+0100], Sebastian Andrzej Siewior wrote:
> Worst case is 100us so the worst case is not short. The documented worst
> case is 20us. Might not be sort either.

Thanks for the explanation on IRQF_NO_THREAD.  I fixed the wording in
v3: the sentence now says "bounded udelay() polling" and states both
numbers (20us documented worst case, 100us poll timeout).  Your
Reviewed-by has been added as well.

v3:
https://lore.kernel.org/all/20261209030106.222878-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
