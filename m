Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956071;
	b=wkHpyzovIINcRnRUzcCWXAW5YNjcnHUOpyVrQJCgabc/Xc96RdXxoAhhY/YzDBh7tV8p
	 pz6EaR4AEseNtbZT58Gi4sC9vcX43GrtEveP1U+l5uTYpEkskjHEAlmqVQLQcO+Y7pCRd
	 fuCQFNNxlwZe5sVaO6peRTBDhwZ9UkpmLC2v2+UKQE9QZeGn+wzROUxGYLslZnVzwc0lx
	 IbsS9g15AJ3fNyZAsCNJCmh+gcGQvJzDZx78D/r3hCBNNeEBPu+Hhr7jzfkJb5JpUHdRK
	 5NXo4rfTiMxcb9wbdcd0vf/Ny+8mtSzrEsf1fDbAyPekseLBCQYkLrFhveUlo6si2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
	b=ZGCYmyr+XDoWreer3fJvc+eQfZsY3yFCtgyqeQdipSlqcejh8yaoQdXy0ZyriKBUE4q9
	 pV0WPgz50KMlvKHX2OadILfACOj4FqTWNa4/XltQWWTwiiD+EO6x3ph/dcqRo5uCtBaoG
	 oz7uJ1KmTTzyJZ3n0J9Rq4+uH/0haNwyOwg50PYV7qMgiMbmvV1YSr60xclUrwscfC588
	 lzkrticlpRiFa9XVmw4sMF4uCmNKtBHwRyXuwwkDvevydH0EriORnRUfECM6BhHlxBatx
	 4KmdF0EG4amgSCJY0jHvP+9SuIAQVCIg3r1Z+VAEOHGTFenovu6M3jjLp/KnBqaKyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32DE606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04fab527eso3460785ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956070; x=1797560870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=R5kYvl4pqwuYqI/1Qc1mfEB7CUn8yPe37I7jrb5E4tFJ7oR0y4+mLGnYv6lTsQCbWa
         WyN0XS1I4ZNnYb+pm2qQi6+IL0v3lCb/AutHWzh9X1kWKm/1SJALE16AE7RyWzF8gql9
         fhRGx/axk2cFuQI69qANrrbDLOWHYqC6ay+t41zc5vNnZTqckoMIdL8h8bgO4RF8bC1b
         RG2G+CQsV1hylqFburBBAZNkrdvkhUi541ifLI9TNf09SfCYonfaHjd8jhEyOHBKU7Lt
         ZzUiKqGLjefXEdIQoUt2uDdsKjUdr5vHZWrFioBr62X7NpZNINLSKY2S+TstKsoyXOE+
         B7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956070; x=1797560870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=gMdjyyKf28WftwOVosalLOhI7o7WfDYDP5G4xfoD382rI2U9/gteZYzjeXWEHV8RlZ
         +Zl8pqvCwrYTR7i35reXHYTvmh32Y/qFSfz9d3yCZdddPJGUnQ6fG0L2VIGdVh+o4QaU
         n3c0ZSgi0+04P6u3847yR4aWr+ayt5k37O8HH9uljYcRBULrj1FgBt+phdeo//dcZGnY
         cyFaWkRyAeh8gIVNOB8YCRBKWg5FAtwwAWsawsq+nNs+DntYBWXI2Kd65051kQhesyfS
         wZl0zDqxpXf3CGWL4XNtf00BJ22PDcO4GRu9Et18TkHNAIERhJDlZcHYe/Xf4cooE8Kh
         IOZg==
X-Forwarded-Encrypted: i=1; AL+hErEBjMduACwdeTd+Fp1juoHcId2OYExM0j5sWFRUScqvprl0l5DQJeavnAfHwiIB59wApBBXtFkvMY4KBrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKcJy7eY5+oH1wc0iSKnvywNphF6nJ+Fd7SSYzmvREcwGS8LVk
	dg4sZWoDymC0IDAuLEmLWSm8J7g91hzAC2famPGmdTTGKBEIwY/pwyZ7
X-Gm-Gg: AZFdTZcqeV7kugFHOeP4KJTYl1nwoFvQa+sKiAMu5AmVBq5W7pF4JyXsLsipSSIC9N8
	p/8ZrbVdRuZOoxwIVBJfhqGXV16Fx19EiM7gSm+p3Dg608Pcpp7EsWiZbVdncEzOcXZzI8vqda5
	Z81DxVElGcuLNdhVXeXolKxzsEIiVMSDm79+GPYp/Slancsm6SVcZpPAVSFoJd3o5egDK21pmpj
	5dIFHMg1+v54FGQO3iGoM3tsgqMqyYMXzM+S/3p57t5BHy+DljQkKKTyao9BAZwWxY6fPEeNk59
	RKkEp7W208ZDoQdHH7HdnwKRWiDKhmhIpgJgdA0G6n3YuwKqd8vvBzooln0D9W3hd9KchxF64CL
	j6OxpJqfQAhCVqZD0hjhCdUJDoPMo+DZBRjkQZDBOXdAZ1v2QU7PMiE/4LgSwMsECGMjsUk8qKv
	qWlV9RGTT79Y46q158q6+n3M6nALjECNLPkrBX42QHo5ufL9Pebr2eTg+F72VPrVWTwTp2hqUcT
	h2umE3R4E45KjfR/x95b+q4MfqmeLYKTXLNnXEe5DO9BixRTcTGHsMsWb4uXUHItHxJzuSOlAFy
	gG+xIfQTYXer86TeNo2UMwcYQ/FVeV+PflFMzvg+4g==
X-Received: by 2002:a17:903:983:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f47b7e1cefmr12174025ad.9.1796956070163;
        Thu, 10 Dec 2026 18:27:50 -0800 (PST)
Received: from localhost.localdomain ([183.62.176.219])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990c6csm4888795ad.32.2026.12.10.18.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:27:48 -0800 (PST)
From: Yong Liu <pkfxxxing@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
Date: Fri, 11 Dec 2026 10:26:37 +0800
Message-ID: <20261211022642.347627-1-pkfxxxing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120035521.2098757-1-pkfxxxing@gmail.com>
References: <20261120035521.2098757-1-pkfxxxing@gmail.com>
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

Hi,

A gentle ping on this fix. Xin has acked v4. Is there anything else I
should address before it can be applied to net?

Thanks,
Yong Liu
