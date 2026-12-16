Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428082;
	b=kJ20aa0X5F8Yt4HUFUZF3Rz0U3bVva9BuEs2IqgKExgTPsIk6GJmmMY4q1mOLgMzRQ1K
	 8ikdVP3RHcXXvz2zjPZai22BFxMPZFqN5glbt6U7nTdKs15uaB0qv3JUPZbgf/WDxBQ6M
	 xLbjRNvR5Sn9yg3kHOq43pKklznzxXaXE94eBUzlynWw+ZXEFOU2vFixVfp9NaMcH7goy
	 iqT2gqDdJxAzdW3aNDcPI7QO5mVLcPiltJIAbr0z/KuvuJhIbJMrkHS6wOv5Niit0LiXl
	 Iq9sURnJG4lYLJdINYJPjtdKrq8GfTTvtmOqE5RJuYKjXv6/GqbQV2AMnFc2l2VRd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
	b=RWeF9pj7VusnnJgoT2L6YDLSIjBQJ0pmnunfkigKu7/mYtdP5rRDaMEFdN8OaDrfNVyg
	 kAuEL+1HdfpZ+9znO/TWPHpmamGeHsFBz+gtNAMkWQEL9G1u8CaBF+8iZzFlJj4Wz1R4H
	 54I3Hl/nSsI9lSgIRMRfKza6hV5Xp3yg++CJaFMWldruPGbX2dzPjAPS2zASwk//Y/jf6
	 wtMB+mxxDHgylgDcBU81RhToJyT4tLgzPT2I15GUtGQWlE0HWJu41+UfYBPGa+STBlHoZ
	 5qxLYq9ZJwzxCJI0hZkdU5tWzWtg6jPP2AcLbooGNd6gGh2D6ECJGfGwmK7M5/pbd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il8BWqMC;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3893B606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3893B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il8BWqMC
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e6cf94434so17973191cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428081; x=1798032881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
        b=Il8BWqMCUNsuOCoeLkY4Ttv4VX8E0Mr/3uGPOgRLXKMHjncT6oqKvNugwmMq2TNJo0
         adeQq2PXWqY5c6rnneoJ0+tdV2Z0oKyU/QdpSzT2XMZ7TJHekh0+GXUfjLAgjzOO1DAb
         RVByopFfLjWHvLzUvAjOf2R7BScw5zGNcEnwI80zMisU2UFBIqcIfmPjwgVi9wJD8RJ4
         OsVjIrz1lYum+6/5Lu2ROCUdRiVLrTUaQBlBFq44rEIjlGZBt2T3aex+UodpPsVbv6Gg
         Q9zxXOuiAhMEzBDr8izQrKQa54Z+KbluCnOHc1ApYMbJcmMChLztGkiVPUrECiLeItrW
         je1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428081; x=1798032881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
        b=A4O6+Y5XNt0iRCY7cyYoDgjCjurgCcvnfPY6YE8lJc4Wx9nNciWpWRQEs+iE3s7OYO
         z4HyFZgxx+AuM3vmUosK7+ghutuNKNGsCnOtW3P0ijkr/937HceMGuSZcENrhE7/Efhj
         luqr2W10wQ3+G/VtHs5UBtuAiimntzVBwNd/Uy/V0zPXY8pOsMinXll9iqpe6lGjwKui
         XnARdw5yONQ8lDeLXR4EVIzYOAyJes4hHjVZ9wcB8u5gBSOW1JV6urO0xTX/v5isz+tG
         6+WELIahkalupS2nw6VwV4i2DBC7ZVkeGcdmgEUOOxZdYMvGVqwBp0xg/+eykKoBop/J
         AsrA==
X-Forwarded-Encrypted: i=1; AL+hErEhoHvZn7McaXww64aQTR5XTSsf02pSLTRnGoBgxns5tWXcPlheDjCvOsYwQ86Cu6z/IPImpBaIWSYaW68=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjtxTzTUWOfqR/mk3GJQYZ3dQ8M7smHCoWrEowcCfSD/fIoAnB
	yDGMNjMciTgsbgaesYNI86DiiJPJXt59t1WMOMV9Ll1YX7d2It9g3u87
X-Gm-Gg: AZFdTZcwd2kO8hkM0Lh8jpBme9+cSNFQkqdym6Mkq/rlgd2IK2PTAsOp3BJRYbPm54P
	imysvtTHGiMHl9DUwBn/dWdP+wpLmahfmfLpentKflxb7fD/o+cOcDT1rA7o9ZjTyyp3fCDvWOp
	+tGuXXlw312TwiTgjjxvN2vFmWjb7g9nZ6oiWbEYHGkAZXWquD2lbFJI+JpEoxstOaT5FsRIXrW
	v+62zkvw3YRmkJQALBXwnt2mRFJMrDEAPdF83ZEu3lyhnLrnLW0YFzNpS9PmRJtta5kbsZbxCaq
	4ViSuQyGw5xcf+iK/YS24sfjcvcKKO+si41SZZMbCh2W4pLMEHXrHvY44FFWFEmpEitZVGTjj03
	+9Aie6adKh+lN+qt545eNwLT3L0CF1cXADhvJNC136YtARGMr9W5IFfQAXnGg6HXQr/gtuMyvWp
	eYvc1hbX+cWoONqsZpKFFWMkZ7CjDluypCnZ1ZMSimzDJeCIzCv2FbxBZgel+mAABy+dhNcavwl
	zVOwij5RQKagksB3mNmDDNhQWrRBe6FYoeq4VXE3JyN5DjVXGQvQZhSZz5YxdfImnZF1XEAYFOc
	ywyljySSPLMcq8imbh1Y6vHJTAz9LLKS3y5j4Fi8+nMEv82Ts8YrE/Xp3Mm33RH8qB+147+ODdR
	4tLLVrQ==
X-Received: by 2002:ac8:570e:0:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-5603fd77190mr32361791cf.8.1797428081075;
        Wed, 16 Dec 2026 05:34:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:18::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e3fsm19349471cf.20.2026.12.16.05.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:40 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 0/2] mm/swap: make swap table allocation more reliable and efficient
Date: Wed, 16 Dec 2026 05:34:37 -0800
Message-ID: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

v1 [1] --> v2:
==============
- An additional patch to use GFP_ATOMIC for the atomic attempt, as
  suggested by Sashiko, Shakeel, and Kairui.
- Describe the worst-case in 2/2 (Shakeel)
- Additional testing results
- Added Fixes: tags, as suggested by Sashiko.

swap_cluster_populate() first tries to allocate a swap table atomically,
and if that fails, it drops the cluster locks and retries with
GFP_KERNEL. Neither attempt works well when called from reclaim:
- Under vm.defrag_mode=1, the atomic attempt fails whenever there are
  no free unmovable pages and no free pageblock to claim, even with
  plenty of free memory, because it doesn't pass __GFP_KSWAPD_RECLAIM.
  Patch 1 switches it to GFP_ATOMIC.
- Under PF_MEMALLOC, the retry can't reclaim and has the same watermark
  as the atomic attempt, so it rarely succeeds. It also doesn't pass
  __GFP_NOWARN, so failures trigger page allocation failure warnings.
  Patch 2 skips the retry under PF_MEMALLOC.

TESTING
=======
In a VM, we fill up the system memory and swap with anon and then drain
it, so that swap tables are freed and reallocated. We trace the system
to see the successes and failures across 3 runs:

                            +---------+--------+--------+---------+
                            | vm.defrag_mode=1 | vm.defrag_mode=0 |
                            +---------+--------+--------+---------+
                            |  base   | series |  base  |  series |
+---------------------------+---------+--------+--------+---------+
| tables allocated          |   17029 |  19861 |  19927 |   19901 |
| failed atomic attempts    | 5954896 |      1 |     13 |       8 |
| retries under PF_MEMALLOC | 5954896 |      0 |     13 |       0 |
| retries succeeded         |      25 |      - |      0 |       - |
+---------------------------+---------+--------+--------+---------+

[1] https://lore.kernel.org/all/20261214141729.2689622-1-joshua.hahnjy@gmail.com/

Joshua Hahn (2):
  mm/swap: make swap table allocation more reliable for defrag_mode
  mm/swap: don't retry swap table allocation from reclaim context

 mm/swapfile.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)


base-commit: 4e808629daee8d03cfb93f5be71b9eb22a91b8db
-- 
2.53.1-Meta

