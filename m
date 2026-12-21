Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845761;
	b=OP3pR8pn/zCPguNGPa1XK5lqoy9/4WkKPcZw5I5ohwgAkN2C+LQRjtbp1w3WSrDVFR3/
	 5v1zkKWbK5bCwNQ77uz11/W3PN2ThK0FhDSXRAX4Cnz6XM2udDfzA0J7nmwWBgHIltWkA
	 EwhBZ90F8bFzTV911Y9iSktdFxc5I8hQ3JJv04wvfdvf1tGLXUOYHAlrv8n4fuz1BxIml
	 39s64+cnilL3FCFlOGSC8KA3uMwAcy9gLv8CZk75FLhwjxX0OxSD8nF269uNzgFHajWx5
	 PujYh9Te8RTjC4CVXAE2jV+oZ6q9QlWw9gSpM2D02RQOiGTaxcCmFUYzaHbQYotdb9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
	b=OEb0MXyqfTt+KrSkJmwrUOYW49YfqoX5U/cxUXt8C0qi9KwHkdiMb9hu0b3R6B/J8lj6
	 yOH2tZu1jtoke/qtwRG18PBmA4wkrgRHqOPjaN3+/u5gKNH/6aRW9bGV3sw8Zj8MWY8hP
	 m0isMvvCVDl5bFvzWoKyaePymAl6X7GcPLJi7Zp5e795C+jKcJrFA7Z+MwS6mFKtN4sbA
	 Vt/Rzi0pTXDYMd2FHmD6eyaBK1pjZHQVFaZSD3EIouJdVzGyveeOk3VepZLnwEixCN2PA
	 cdbVu99LlCwjKXBGGCsf5MCGeXik9T/izVsRU89RioAYi9J8V1iimbpoBqyi3gm2lLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqZaJIlo;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D808606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D808606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqZaJIlo
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1739451b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845760; x=1798450560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
        b=jqZaJIlo46l7k5l5XJzyVSFZ+f1NTEmi1Jta6FTJOVY6k2IB8pfD2V6wgVHErNGgYp
         hBX3ubFOL/M6qC3K7SFGON9FzQlXcr7v5t+JZaDC9H5p28l2icfywooYoogSlGWSzofU
         SmNHRI28nnD6j8/k2bHuyo6xXm2gd/MM8XgijxHHWQc5KrwwPopPCKM+GAavSolwOYSp
         hf5qHV37g4AP6r3YRi06RF2f/X2a0G8sR1IiZ4woIVWFkh/EGyAEyICq4i23aNVBtXDd
         T1yWBugn0NQwLy0YvgPXuJxN3NVlbnmqhquCozA9igKT71qDFtHbCemEcwdHLr4DbQlo
         GfqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845760; x=1798450560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
        b=Bss4FjeCDuo+n4uRU3ecGqEWzfXt62QXR73GJxsZxWFkQCWzSqOg/PgPnCcoRujuNb
         F/yPwurmivcq2i7t7/+WsrBnG31032useUtOk3yMFTjog25sgPwHjj2Wl8a7gEMuy3K+
         eedNtcZBD+Maj0ozf2fnT0lrRZdsWo6oNcI4jZeVvartknTtZqsn5QBkerILqubtzxWl
         quYmrlUBlCmMb4+On37oSLlYTjRUViqy+eKOOZ8OTpa5c9l/0dJUWEL0KVlR0EHmTQRM
         CoH8cMNXgRKejClxbjaTfbHQvRqRw6Zc5b2Hy2pqyQAb+sgTTSjSDnSUOUzIvaLrBnaH
         WeYg==
X-Forwarded-Encrypted: i=1; AL+hErFVdx5TL+06emSmfbyV1bOzVC8ffztgy0jzUBHKm1Ff7SlkpR79BcgTgm7KeKKbX0lACTZ1t8mYh9SDfns=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhpoDjsKvDIO3nd9pfT5AstQotqdUaDMz7sNln0aYtzziM9cZi
	2KE1it8AsStuKRfEBELpisWyJxQxeVkcFlQN/uGMoEFGOTls3dkbBUtB
X-Gm-Gg: AZFdTZf2tphj1n9/HUBKzSQPwbBeoHwqP+lBZbsokI+Y8BHer9DdTHykgHe1xYPGOOd
	iTf15HLHnVkrRFYKvy6G1t/oSdHmwfDGO/tppfe2ONe4NMKBgeo1eRnylWwqqJf249fB9Ur6Wt3
	OxIZROVg/xIZFkL5bpgL8Ap47glDdX1l6ZdC1P5mD8zrjrSsm1clujebkNtRiT9Za7ZD6FK+ADN
	cjCgzj6zW4FBclfgxrVSQDt1qYOLRJkZWX0RveAaVRuHkmqf2xTG0GilfbqqIl24cYKPmj5zGng
	9K+rMAC5NvewDLknlOQk1MSGNv88NqQ6SA8VzwTXuq9nS9byNLxa1d7DPTrUGQrArZ/4FyZYGeL
	XupqDIihu0AiHFmjwPFvP+NV+/4D6E4adBBLsJTBmLTfrv0Yg7KIrVhppn45KsBk6355wpnPVzG
	BQgIuHhid9BNi57MZo+HUDgmGnyUTz3PGg2t4tbboLCLAGI3Bfpauc1R6uIoEZJfX0SqbbiLeVN
	tPoBXgGjD4vp9E0xeVwclKswlneosf9yGCWbUIcrufwXJ8eY5LnN8AgbEQWEy0E69fljp72+IZe
	0oprK49Iw0en/VIgCPZFnMeeVqiZv2SMcZAWckn9s2MNwToURQ3K7w0jRsFahxu+YBaHmKcUMcQ
	pmKgnIu0=
X-Received: by 2002:a05:6a00:4aca:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f246d95631mr4625043b3a.36.1797845760057;
        Mon, 21 Dec 2026 01:36:00 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm4963145b3a.51.2026.12.21.01.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:35:59 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Bo Zhang <zhangbo56@xiaomi.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
Date: Mon, 21 Dec 2026 17:35:28 +0800
Message-ID: <20261221093542.48744-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiang,

On Wed, 16 Dec 2026 16:47:11 +0800, Xiang Liu wrote:
> Xiang Liu (2):
>   mm/mglru: skip lru_gen_age_node() during boosted reclaim
>   mm/mglru: cap priority in lruvec_is_reclaimable()

The early return matches the one in lru_gen_shrink_node(). On the
first pass, kswapd checks min_ttl before setting nr_to_reclaim, so
keeping the priority cap local to that check makes sense to me.

For both patches,

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian
