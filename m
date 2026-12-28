Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427305;
	b=cGKsseuQpD8TddrXifiEPo6IlwzcPfcXXEpRRqWd5KAJvEdfMrviSTJlYATOclh+oNNk
	 llqneXdCvN8eyeFnyJtBZ4h95Gyi60qn/hHeYv53pHZwrKB0X1GxJ5cV+c5VAorwzu9gr
	 TrtIOaOj7hszAMkRTTvUADpjInY1lDhui9CbmMvEu87iIQSuOIN25LP00yZBQksd7i6T7
	 bGv6qRmlxj+vufMygd9XJGdAstXidNES6IdbyiKfV44+QTqd9qdlz6RkYvT8VYvmFeKjn
	 FRAI/iFuhPk9RPaU6nuNPKHHdjX+uSoPXRD3pQbsTRT2k+JlzA+XD6JE6SrR6Au+OIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
	b=ab+/vN11GCoRp1L/dmFWcOvmd0Ax/CIDlJQKQngZ5JJcOdG38emdDPhUC58p7FU8MTcs
	 nR2yI18ao2E4ST8CdRm8blEZzChrwFb7Pf/1/GDsgFYOuwgXbpZN+wZ6EcMwKRdI0E6n9
	 FXzbFkoYTa3Y6BtYcTJhJHY5pAGdaWTrWdaOcm+C55lCSEoUj/QXddP+aP76WJ/qL9pQy
	 RfcEkzTJ8Wf09kBGBlPmMbv8QaoxOrXGvPPTl8tVp0sNLij5Y6tGKX0AaKpKdPCevhp8T
	 v1+At8WQrKEu80BMjCzd6+gTXwiE5/rereAgVWzdOEvCdK9Lno8Dx+P+57vZBdotMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9JJ63C8;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813E5606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9JJ63C8
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59f770a06so27195365ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427305; x=1799032105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
        b=D9JJ63C8LnSFxMVchYS9W4Cqgtkim1kXqsXLLK2JZstTMbDt5+zchQKa+/7wn1gl38
         AEU1Zh75KsASqHeG6kMuFXSVY7TcjY1gYdGdk7kFSXvkCEFlO+omdvrHrzcmBvidNmdY
         VQkx4CCHm3/MTbxbBRBjraCn+WjCj2vGdkdxaAGgndITsXtiaQpcLOWv1gzGr7LMPJht
         4O395uZxXwDpBBJ1N8b75B3PxSUhNdkut0Fv/AsZmVjuPGRETerzc6A2JHUQd8tyolPa
         ySyReKSSZdojekALrlwLN7OprzH5jR17tFvirDoER0HuaP7CLrp4vsbajwiVuFZqj8WQ
         wfBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427305; x=1799032105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
        b=hGPdh1h6+Uui+BlTqMmPxCuIgZQVYU13+5n51znfLGsa3SSqa57XNgTZ02fnuF48H/
         5rhoqsHftSWHy5SOpIMGhQcD5IFFvk0CvrY6oI4G37hU4ZQplkHG4XCivwSN9wSnitV0
         cqlu1KpZ5oliWOYlegZzO7glYMhuqdIFQWP9yRhOBYmrhTA0QJWhdr6HizyKUb3v/OQ+
         j9FqlyXIPPO/+gww19L/Fi6TFEbV7qmoLcR73AK0W8f4g78da5HEBupw4lukwbFrPDEJ
         qWkmYsHr7K6ivFIfDh4EphXSTh8XsSF/h/88SQo8QDFndNjoXh+ufXl+iPsUMSF0aWkL
         v+Jg==
X-Forwarded-Encrypted: i=1; AL+hErF8czgJgGwKC3FnBUZp3iLWtWDifMl8h5Bmw4bJ2LW6GkCe9F0ULLjoiG9pN/7tybzxG6qHpx0cBNWrjDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtcOoHppEII9K/09HCK3Z2sRl6RC6srWvoDhGjODDETIsbf+kY
	R0k9X84NjnVUvIGh0PUGe1OF0nfP24K5LpWOZdZbpcPTnXThKBtA/Ksu
X-Gm-Gg: AZFdTZcux1ziITpwOfeEPtD6SetnnHwPsWAuEt3ol34VwMAgT48VMkkug/6vAKgfI4O
	MN5a8lzb8SAaiu2Ee0D0fGLqHhIou/YuPuq63qrzXOsNBX7U2udsqgVt4niL60cVakKxDh72N9m
	G6Eg0zOwAWgY+GTr0g0GE76PPqh24Ece93KKPr9fMxd+XtkVEEW/ZbbbGxSDVgaW9qEp1JR3JGr
	ukr1zHL/pWrcI+/O2NZ+lm/YMzMGJcZZHrl3b3NiXQ5CWvbZlZnAwTb9aOzBE46AMN6+wg7Z4za
	YukIC+TqM19X88gXo3seRlGyZj1Kd1xRMOp5g4JYMjzdI7X5hDYSIjLrXrDFAhA14InOgzaLFMa
	64g2mahtIP0IC/zD63S9YkA8EVRGjDI5Doeoxr7FwwykIVvEDVQBXCzT3kWP+32ij8A4piMchYr
	+p82r3HMXhZrMo35YnNLQSXxf2fvIRAo/fkJKmFC7OsvpycMDWYw9syZX0Wd9nz9dps6ajkYUFR
	vPlREHc4MbZgR7zhCUZ/4aFApYb5wWSOz5w8j9Asuk3CsyQ+m1yys6xJVvW2wHC2i8nJte0WrBb
	B1B6UQUuBUfh2doSyNZD7BPTw5TCPQ0AZV0eh68nigu7IyRUdMVEvIzjN6rUG2G4Kr7FVa4vrs0
	NJtYEGlvJG1kJvmfDxv+vBMcGFhNiFYPkQwNRKOa9J6wVmeWY2P5iYlz7aUdsXLZS6tleFYf+yk
	WW262j5G3KRNCERNiH3EjCnkbIPojkjDK+LIztn2OVK4/RHu5Ru1qS13qE
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr131094415ad.23.1798427304696;
        Sun, 27 Dec 2026 19:08:24 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm121307265ad.43.2026.12.27.19.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:08:24 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Mon, 28 Dec 2026 11:08:17 +0800
Message-ID: <20261228030817.3021023-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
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

Hi Rik,

On Sun, 27 Dec 2026, Rik van Riel wrote:
> I wonder if that sc->priority > 2 thing should just move
> into a reclaim_can_trylock() helper function?

Thanks, I'll do that in v2, with a more general comment above it:

/*
 * To keep reclaim latency down, skip folios whose rmap lock is contended.
 * Only wait for the lock when reclaim is about to give up.
 */

> What if we're looking at filesystem pages that are behind
> a contended mapping->i_mmap_sem?

The change covers those, too. I'll mention that in the description. My
tests only hit the anon case.

> If we want to go one step further, we could also
> rename rwc->try_lock to rwc->skip_contended, and
> the function above to reclaim_skip_contended()

I don't mind either way. If you still want the rename, I'm happy to
include it in v2 or to send it as a follow-up patch.

Matthias
