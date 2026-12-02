Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192126;
	b=M/oWMNh0dWUt77WAL7GzTcMObQHDIT6WeDqDPjMj8YnWP3sxHxdqXDMNhMzx16Kxulov
	 1DMPEMai04TxILW63iFm24g9v33ISrQghrPaW3WGkq5j1Lf0/dLmgjPuN4AeDBSMXDL/3
	 te+i4aE3vcBwSO5lrhCqgTD2RCrlN5jOoa38mU6kG93bViMGTa/MITvX1jbXJRT2FquHC
	 RzlC+NMUDJbve42fAqhfxAVtUUgbtRdrvhNtGuNOv7wz7R3CDo/JG8fxJ8LUbiyNP2Epr
	 0cDUjYyhWUlhEbwDeuyZkyRtgJs34l9zWB+gT4DzM7YXPrtDnuz23R6cnnZDZ5qy44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
	b=h1udhRCaBpvwcM8W5wOft5zESAEJoH/L3Ywf1YRkckrKWmVKn+mIFmxCz6PkWhu2vMhZ
	 C1DHCtS7Aw9MCFCeQxrgkMGvQH2HJGPuStF1XerQ69r603trr2QebxmJBVsMR42CxtEg1
	 Ak/rwiFL7p/fX27DChRlFUHRAvnuuhC6NZe6qXaIZUKYsQ0igwo5Z5JkyhLtsVtxOz9iZ
	 YzeEKFgXvT1++4Rxoz6bFltFwTAKH+Y1HAkRfgRxgWGdiUf8VU/PQhA3ss2PpP+nd8Rlv
	 YL0VXb0+fj6kww33+kGny6AGZKqgzvdO+waP8rvSQu7eTeFlSAfI7yiY1lQ0Hst/UxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsIaGzYd;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DDE606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DDE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsIaGzYd
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2082177c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192125; x=1796796925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=RsIaGzYdKtbkNgx6+EPVYj824BHhwnJu3+bKj4MeGuEQY/rhL0tCBgvvz/0S9j50q5
         Wh4fa+n+jYv4Aw8EQUsfZQf3l6mpoP8nDXjzoq+eHIaZmyhVRG0jt2DvH96Th6ZJ8p3p
         VUPEJkyzasew1cYdQWPpX9QnE8x+UJjuA1iF1f9ROAT6KOYK1XlAw+E7QvhoDaUjcFnU
         Yqm98+DTRDI9qPhciwaUEVq/4WemhnNu1omnKfAL24BYdp2uEwqlNhVXMeKVuUFp8OA4
         KCL0BF5WBPMA9Hu/fy92ipIFSi8ZoJP0dcrsfk7GTF10hYZLUsK+Bq5nX2KQQHj4331T
         1llw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192125; x=1796796925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNOCd8iNvzrHLl5ZAdKS6Mb8n5GNh9vWhXxQ5p0rqqU=;
        b=w8YGAO8Fy8ETdmX/73ZougRgRsnhnARdSLw1awp029lVPbSHMyVhG5S588NiNvk6Iq
         wcIk2TUX0lltvSjjA/Znt/xYpy1SFSKYsidaQfzTCoHfYzQAopWkNQpkmZY/TkeSQ+ZT
         fBRJbnNWrfk9josuAJ4CJI/h05MeZQiwd1+yXGWpbOhBLVQnQeQwuHpPkzs9wTWqBUEW
         qyl/Tomh50hNXK31jCanW94OgVYVV5QGmypL/kGjmjPMJNsn3AOXFA/XyslJE14kgFmB
         g3IFAuvJ5y6hXiW+q/uG7hd4kvpE8cNKyUhjLXjGtvrc2dvodJudHy2Ozci0RrWHv0Im
         OepA==
X-Forwarded-Encrypted: i=1; AL+hErF9EgR2C+tGrjmTvxBqCfVqwb+4K5rUO/0zV5NI+OcQTsRSv5fSlVu0rOGQe8Tngbxg007Yir9AIxlSkKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M3eWQI3kscfyEMvIYGND1/yDmUJsa/bS+Aef4wnbIJ9svsXo5
	k5SDIBSkeF3FtnRJ0yavrFSBjcyy91BmkaNeYwh6solPS7zOjq6RV19b
X-Gm-Gg: AZFdTZcmwS2ZceLEYSYZH+qkwqxl3UNyy3WgIkSYXP+Ttm1LYDAJRjh4SG1N1ou/6lU
	zbE+aFRHh3rt6+iaPdMIli2RlqrU5/a0krf9L6jf6UIeUNsBdl1H6jvkbabRdl9+SZe2Oo+7dYm
	JxRxG/czN6vy/Kq85fzUm1OgIY2tuoghxixs6kM7wRtw1Bt/oaYKlgbxWLVPeN93Jh9gcgA6JUj
	ulywGmFiT96ZeOuunIQyBQExcTBIQGjz7aySDBUICXA02WUs/KtXKHPIxuksiudHWnjqnOz+XAu
	tmiG8AbqaKWgqZ0lljT5bYl7XXJmhWTTXBTXVYxxa8h05cKRfMyvd3hnHX5rvMUEuhUCKel7wSR
	0wOm3pKbtrqnXKpIxuPMR+xHQ7B7Mg4gjNTD+C+WSC4RbCqfsOiWO7yllfqSn3NSjoD0ypU6mia
	BZ8WG2L4Eyemgc9UMUqhJFDBObjDL+oAJmmQcWTfQ0Zpc0SDbDylxx+vLckuPXwCEymydVpBk7Y
	PogDGcrnGcQ6Dtvu3KEUCTAfHXGQm1nwU2fnG3LiuamHPBBfjpN2pp1M7F6aLUw7O3fw3y1iEfw
	MpRhuvYvhIWt4g8ncvDWjs8+pPbwjhMR/iu5R3f0
X-Received: by 2002:a05:7022:3f0d:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5568f03b6mr41492952c88.31.1796192124800;
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
Received: from localhost.localdomain ([204.13.155.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm93006059c88.10.2026.12.01.22.15.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 22:15:24 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Chris Li <chrisl@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v5 00/19] mm/swap: introduce priority queues for swap device allocation
Date: Wed,  2 Dec 2026 14:14:54 +0800
Message-ID: <20261202061502.89284-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
References: <cover.1795439990.git.lianux.mm@gmail.com> <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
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

On Mon, 30 Nov 2026 08:50:32 -0800 Chris Li <chrisl@kernel.org> wrote:

> 1. Replace the two-level structure with a single, statically
> allocated, priority-sorted array of swap devices.

Thanks, Chris. I really like the idea of a flat, priority-sorted array
with per-CPU rotation. I'll implement that in v6 and work in your other
suggestions as well.

Lian
