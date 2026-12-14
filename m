Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214490;
	b=fSdL+5XL5HbT5ZPKp73vjFIQWq0ndl7m0wnyh+qGml1CiiScLhx7RbW5ibkR3f7Jore6
	 938BqE8sy91t0o5cY78LmSp3f88aLvdjCX0caxullILpbK5yivkDVSGAkJjpHfcopjimp
	 K3DJk5RdCqGkMmygRLD8DNLkMNnw7r6dnMpVYcJiJT8Ygc+3mJD5DQQ2Fo2LhEthkJdJd
	 2S+B/VomSRCDnK4Q8VsR6NK+nJy2OA3eH9qy8VzXn7u2ynyUGVaeCwdsf6Hophvt6xLtJ
	 orzkDJ+Hqxg3C9+V20hVtMttNSG1mKwXgY0bVcAiwXHfDfThrtJCjst4Dt8tJPmX3ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214490;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5y1nrJ86/SRArltmJq8WnigT7c62yhBafQzIqxP3IiQ=;
	b=ffz0GLt0NoiSXehfRCG/UTxUQmYF3ilh3W7VOXZlqX80f4ZbC7RLaN1Xp9nFyvFPnpc4
	 CHQAWFlf5wndtXhuta6HP63cBFpmuHtH8Eq0k02jmvX3fFpbheH7/plUVhBf32AHerNQe
	 zMNhiGROpuYjvpiUYlFe1Zaq8VlglmahHTVA/zQfqWqow60wFYMbaI6eP/E32GddOwly5
	 gWhTMCMNG6svEBJeU+b6XVTFuI2F42J947o0qocSbPTJoWcUXQQuIem3pkabNgTqOKjbO
	 lbH4p9oG2EKtotKiIU2s7tD1lxX4sBGR9UxCwN/SPSs3yIn0USdzchV+5qG3mML5afA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P0GiCP+c;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE1D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P0GiCP+c
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=miH5aNzd6bB41ZdcYcwdpSLSMSn+WkLwa3Pa4SOd2Co=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214488; v=1; x=1797819288;
 b=P0GiCP+csIwLe4KDL1q3yQQNZuW5n/Zz4D4IrjdajNba5HcVLxEAAu/uxwg0MFSBS6WLi0TI
 4yIxDFbE6G+weeen0hsu+27y7QCEl3PPBYGWnHTPzKYeXPiRAftRlySAAW9gHjIFYgZGlkmVE0y
 qnAivsrhnNMlfcrPNbapMYAM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0fecc63825987ad7;
	Mon, 14 Dec 2026 02:14:48 +0000
X-Mizu-Trace-ID: 0fecc63825987ad7
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org,
	pedrodemargomes@gmail.com
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	xu.xin@linux.dev
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Date: Mon, 14 Dec 2026 10:14:39 +0800
Message-Id: <20261214021439.204482-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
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

> >>> Configuration:
> >>>
> >>> echo never >  /sys/kernel/mm/transparent_hugepage/enabled
> >>> echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> >>> echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> >>
> >> Given that the default is 100, and sleep_millisecs is 200 ... and it is known
> >> that frequent scanning is harmful for performance, what is the real world impact
> >> in common setups?
> >>
> >> IOW, do we even notice / care?
> >>
> > 
> > As described in the KSM admin guide [1], the default values for pages_to_scan
> > and sleep_millisecs are intended for demonstration purposes rather than
> > production use.
> 
> Well, I argue that
> 
> 	echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> 	echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> 
> is not for production use either?
> 
> > 
> > At LPC 2023, Stefan Roesch described the use of KSM in a production workload at
> > Meta [2] and presented optimizations such as Smart Scan and Advisor Mode, both
> > of which have since been merged to reduce KSM's scanning overhead.
> > 
> > This RFC proposes a complementary optimization. KSM already computes a checksum
> > for every scanned page to identify frequently changing pages and avoid
> > unnecessary stable and unstable tree lookups. Reusing that checksum as an index
> > into those trees can further reduce lookup costs, lowering CPU usage without
> > changing KSM's behavior.
> 
> Yes, but the change is not completely trivial, so we better make sure that the
> change is actually worth it in practice.

In our small embedded device use cases, we actually configure KSM in a similar way.
The goal is to finish 2 full scan rounds as quickly as possible and then stop ksmd.
On embedded devices, we generally don't want ksmd running continuously in the background;
instead, we trigger it during specific windows (such as off-peak hours) and expect it to
finish scanning rapidly (e.g., within 1 second). Therefore, this patch has strong
practical value for us.

As for the patch itself, my main concern is whether the union overlap between the
checksum field and struct list_head list is completely safe.

> pedro@fedora:~/tmp/linux$ pahole -C ksm_stable_node ./vmlinux
> struct ksm_stable_node {
> 	union {
> 		struct {
> 			struct rb_node node __attribute__((__aligned__(8))); /*     0    24 */
> 			unsigned int checksum;           /*    24     4 */
> 		} __attribute__((__aligned__(8))) __attribute__((__aligned__(8)));       /*     0    32 */
> 		struct {
> 			struct list_head * head;         /*     0     8 */
> 			struct {
> 				struct hlist_node hlist_dup; /*     8    16 */
> 				struct list_head list;   /*    24    16 */
> 			};                               /*     8    32 */
> 		};                                       /*     0    40 */
> 	} __attribute__((__aligned__(8)));               /*     0    40 */
> 	struct hlist_head          hlist;                /*    40     8 */
> 	union {
> 		long unsigned int  kpfn;                 /*    48     8 */
> 		long unsigned int  chain_prune_time;     /*    48     8 */
> 	};                                               /*    48     8 */
> 	int                        rmap_hlist_len;       /*    56     4 */
> 	int                        nid;                  /*    60     4 */
> 
> 	/* size: 64, cachelines: 1, members: 5 */
> 	/* forced alignments: 1 */
> } __attribute__((__aligned__(8)));

To Pedro:

Could you provide a deeper analysis on the safety of this overlap? I will also
take a closer look on my side.
