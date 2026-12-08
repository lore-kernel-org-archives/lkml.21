Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720657;
	b=GxlLhQottTwQ0TINTbj6jfPxU6v4y3r5NM/vPay2Y5F6JQJbn8PG7AlkJ6Ms3WQQCj2l
	 ZAHmO5dOGf6ye8fcGjy5j/Rfdy/ZW97M/qrOQMq3r2CBIEmGjD4mG8IU/B4G6QYDq8yuE
	 yWNL0hKm/K6V8PXZi7hUkN8cDcHfb89YFKhWJda9BOYWMKFlbS/3D0ixozyvWfsUqCASP
	 pa4wJgNEd584zNPKo1Ir86CiNw2uSaDMOJsqqqX83FOuvt3kcbuQOD92sN34UfPnLzwtG
	 iW0OizemxAvBxc8CAc4+harzS5OEiYmKZMWCFk/K6HFKVxT1xA8Sy3m/ZtM+apfI3lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
	b=tDRNFE+EBk4bKX0YaoArMI77DULvHz3eE+6+9jTbvxjdWsE039Hz6xznAeeSsP/fwqEH
	 T59rJiAr8XTNDawrZTvLTUmf809TukfNwX3xJzsq+1OnZUb3wEpTyICsSGpJVnkt+8pBN
	 UpYlStY9eZO1qf9Qg+pbrWGwONrM2weuLvytGz9EiZX4CDV2WbdWLzhkl9WwFpl/RJ1TK
	 8h5uVzAY1Gg7J1eBOFPl0qBPfnb0Jzh2xIbVWbqSiORFEwgN6ENmCJOBGhWYAm/dLxmjV
	 iZDhQ+rkjmXF1ZpPDSPvsBxwo5jLbFKcXsjLWfbOq7C46s93121cess5sfJXVAT30bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgx5Hf6F;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746D7606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746D7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgx5Hf6F
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so1051973eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720656; x=1797325456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=Fgx5Hf6F9fJnNmker9WDqGakASga6l54O+LIbmzl27U118tOssGgxROjOehwSCdz0x
         ZTYrR/i6OFZzUPnsusVkamhtdpSfhuc6wPBmQ9lpEneAXOD092vrhAJSwuiR0Vl59kWv
         kV/GceLIHY/LNXljdh7CNtEdEu7kEUEnYgSzCKen87avh64y2q5Yb72g04e5H86J+ltM
         h0KWu/9fC5vJ1tVEbuUISmKyzod/NJvWLhhdMqQwI6m3HzBflHO+WcU+pQptlvFF3o7b
         TSZlyyLg2TH97k1zqmFKfNuakZLhFn/7Hn5phffBW0QUpUBQ98YKXkSGBTBYDzNwMAqL
         p2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720656; x=1797325456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=DpemJK5ecU7ozOy/8b0sltb//aq90p/8DWHet3+OmaEsLqkfHrLAGJbFt0AjT8fwG+
         PQ+qbx7IPo24S9nYhEchDYLDJXYItF7q1KMtTbp3nCemZd9pjZmoHcY1QWuuYENu1ydD
         tduVmf9tdeHg+CusccDkL1uau3DlFB4qDSH9hfLdAuhxHDNuSFWlvdH0TgkxK+94y+p0
         7/oBBFXpwXWQy05ZSbkkwSBy2+GoH5ObsEZa2xRN/EG6chsPK0w1CaXlU+hqCeHuYSMk
         6oZIs+sPxod0ZeqarRs61tOOGUDvEQoVUY9kD5rDCu8eYJfyYNz4AtDcrKFMNE/1IOWI
         7JUA==
X-Forwarded-Encrypted: i=1; AL+hErH+SLtcYWy1DfoTbs6WfYpWehCtZQcoRvWUPQ1jdFq2zMCrZW5u10EJoob2zYgDKZ86nqDRw7DmKUu8aYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvADShlNHIETNeVblSlEdJDoQ7z5o4tA0p+pPyx3WdmFV6c1Ws
	BPp2FKmtTW2yxKYeWSyfhbBpwYX1+KC+mxQX08mob1OJNyEwFHOilrV/
X-Gm-Gg: AZFdTZcdRbTlKE7c2Hbyb9PQhN/F7bNiCFBftnrh0IwIS7T+HpP2F88seXvQ2kzqHYf
	qRJFZXQNKznCUqRbmanJQ5oiT4DUSnNfVjuufMjW5Kf5iBs/GHNUECMmwVrNnqaeQwVCE7XoGCN
	ahPDuRC7cd9to48rs1ZE80fr3gyr7UMkfbX3VeEszZ/hjBWrX27hHKpSsGRayMrWmPTXuHiys3b
	4Fzt0L+t02cLN889KKCrF9bzTKbSHhJy8Dnd/+edSft6+NZzjRQIGTvd5B8bU/bgcXke65Rom7O
	P8t/kPKlXmyjdO/Qku6CbfHCjtcrM63TyeczwwKORaia60cDi+Yej3irn1qfoZd0RYs9faMAqFq
	8nVNgj3/TC8wEi2RX4Ej/ruNQS4yALO/P3U0i8JF23r07hKnJosqkwR/3ji94xEsY/YoyaL/X1W
	N50qFUKgARyIG0So1z9mO6VGDSrtVvgAaMhAHwXVgtj6XI8Zd4LvaZVcUrtByS9G1BmcQZ8gx7q
	Dve+RdbqtRLe0yWlP+oIePV5TwHpMGZ0gy4yC6hRScup9X+DwRoSuwNhja8ofFnp88xkh7R3fdr
	nI0GrWNbMAZL2mFMXu5cr880NeURQHjl+r/XJVgA7R9kXxA25/lfZFD/MHMn+Q==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr18437333eec.26.1796720656279;
        Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm55513075eec.14.2026.12.08.01.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:04:06 +0800
Message-ID: <20261208090406.214377-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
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

On 2026-12-07 10:10:13 [+0100], Markus Elfring wrote:
> Under which circumstances would you become interested to apply a statement
> like "guard(raw_spinlock_irqsave)(&ssbi->lock);"?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L594-L597

I would use it in a separate cleanup patch that converts the whole
file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
want to keep it to the lock-type conversion only, so I have not
applied guard() here.  I'm happy to send a follow-up cleanup if you
think it is worth it.

Regards,
ShanShanZhang
