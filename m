Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257009;
	b=faEKPIH7MVtRZIpBXnbN9TeAuf6qp4/ZPE84N5nHx2FGgLTuuHJ3RdZ/e2XgGEngN8/f
	 WneqjepQTg8lUfZtoz/HfrWdnwdMAU3wnovTTXRS22jr/GLGnavj9INJpsfElxX1UCVfT
	 a6KkpFexLBu7ChpkcC5CumGZt60fr8xuyTYctOciDllSZ6O4qKIg1lp0A8NY0noVs3wQG
	 I71tuKBbxpFb8mHDjshafh5yGHnypWLR1glgwxyd4shkYTX7cCjs/GGxkW/wecbqFcgrF
	 mNglFYn+QyUlfjWgQYbThzuOUKfcuvhwFvD3QQDkRFMOcC0+OwY+RBFmQpF3svethoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257009;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=J+52FXYnNFj5/9jtSW9x+Nx7vypfV8QZFhK9yUFw5h7ChQrLqHIcbS0Lk8tae2CnTUrM
	 m4KERtVxDsOOLsqJYJTpRywXMa+TwpzEmB2qpEzDLKKPRvRqStKqOxXP4FvEPCX7CEhVd
	 ox4rvU8uugOk28mmCGRCfXO+bM6Jv2V8o2D9y02YSDYrUWamZ79F2/uxpx/4zu1aYZJ3h
	 nTK5Jb0mH7lWKbPEePU/t0gbMmkXg6WRtOQCxDz/NTg41jMZKIM5Rw9pigujAhVTNzpnL
	 xXuFUMJHg7YX+0fsoPc3T6oMt4jF2hVMxNIVe3tvZ81mqdeKPfrAph8MdmNjXQzQw9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dKsaD91D;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GVPfWOE1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EE5606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EE5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dKsaD91D;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GVPfWOE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257007;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
	b=dKsaD91DgDVP7NoXPBNpL9s71xPUcTQqsmKdYL3WrccU1tSTZhmrmnFS4EPCjfGu4u9HVx
	rnpuNlVOpXXVYkAFs0tDWpGZXHjOFA3gfSlxvsd8qz/w5EuON8CxI3Poeo5OQlAtSGR1qp
	MDZxmYDEDUDPyAsJAHyQEbgG/D2jWro=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-230-PfM3-vPKPtSI6mQnFNAI8A-1; Mon, 14 Dec 2026 14:03:26 +0000
X-MC-Unique: PfM3-vPKPtSI6mQnFNAI8A-1
X-Mimecast-MFC-AGG-ID: PfM3-vPKPtSI6mQnFNAI8A_1797257005
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0af48c18so2486504f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797257005; x=1797861805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
        b=GVPfWOE10OnZpMQlR/vKJmr/j1BpJYBP1eqsGTxv1rPdWV/9liU3L0HHxm/aQJgYL1
         4th9OLqXPsRlhogAaaNdMeX34HUwNWpqn2C6E/l65tySVIn7oNGk7OOHa9ds/jyQ1DFM
         /gOtRILDIcWAEglGjmW+OqFSfCHEhUbDVjMoZTQ38dDSNfd2H3yDbkaIXMOZdiEaKFu1
         iBzT0OQMivI12JSxuwDmByp0UhSkx4w3DwiMhbuODZolB6NvZ+cGy3vBCVz6YrBb2jdJ
         AGlF7mwSCpnd1oYr1/JOZaijXBRPUNo8mPJnBHirs35GP8Yi9sCmtpAHVo5zxPb1Mg+Z
         OOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257005; x=1797861805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7LlD6JOOvMq1xqCZn/XtstVotcjBU50FyX+aDkSy/sc=;
        b=TUZhTu3GJjrXSr62AX1Hoq5gKrBraXrOhbVAnYbx+rtObueA02O9HIyheH6KvhHR96
         ZFS10+R/78q5uB/NxbWJBt3wG/kUMXtNYuxByFJrwEwDsnLWB/bfnMB4kvJNzdw9VOqd
         3dK73Ui8haZTOmTjsC5/9qh2QCRrkq6DWasHGigeCfWU9kIR8RceP25V6J/gM3EeU9HO
         ZF1oW/Y9YUDGpfBGTAaNXemXTz4b9GUqNN/bDalG7vVDgzLfSzkJyS4yhvvOVTTcHJdL
         pzHVJX4yD+lVeTQwzypsgWk1mg7DqmH12xTWtRYsJ25nK1fz80YFQndrkospP6sATFPl
         8qcQ==
X-Gm-Message-State: AB4q+uEO+crboNamVYzTS6s3pFb46o5ZXMIBnygs2q7EitZenVn85Ga/
	Yns0WSMWap/RshDA/kJRK5VrQYZtqo2YdOAXL9TjMW4/0oq0BL2uxIFAbb2ZD/VopNR4sBY+MHx
	R1BuiEtakoVsJCfyYdtfyHfMWw1qv+HZbb9ugR03T+exeXMdwnbMog/UHfqcfGNf9PdSs/wiEhp
	shJbz4APakLaoHcvMRxIF4bB2TG9eu0YLqgwuNO82jpmM=
X-Gm-Gg: AZFdTZdFf7zEGC5lyd84OtBuGfmnKGdYFFN6z/ETi+JgLib8KEUD9ud3UO97QKbukR9
	+SqOGQshJZ8Garo0UW5AHFTEFe0PYVqKszyPZtjuQd0oBiNOttlKKGKGOfCLOiyt4DsHXMoPpiY
	Sw7R6F50+fqKZLHtrurwFQpJqnJ3nFhH7CGjG1BUXMJUHNyJVGpczoFZfVISV2bsvWsl9x6mjSr
	qTaph7oK5+QbEdRmxZ85BR4nI8QYcxb6jhL62rdLi7PWRdIaILYrhmrsJvMUVNEVBYKDr/jCO1i
	8YkYGuXgH/zbwqqTW1AUCYl4uBsBeefmo6x6wKSRuOCWt50+BQHKhBnvz8LT++fnVUjV6Cy90ma
	YEyiVQgC/OYVct1t7bTeCrjUEeQyc5+zvbZzLbqjRSg==
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286175f8f.52.1797257004472;
        Mon, 14 Dec 2026 06:03:24 -0800 (PST)
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr10286094f8f.52.1797257003846;
        Mon, 14 Dec 2026 06:03:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm11230715f8f.8.2026.12.14.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>
Subject: [PATCH v12 09/11] mm: skip zeroing in alloc_anon_folio for
 pre-zeroed pages
Message-ID: <8fcf4457ce17c54b68e30d6a6772e0deaca5c49e.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Initialize newly allocated anonymous multi-size THP folios through
folio_init_user().

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/memory.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 0fb676dd2bd63..5648da88be71c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5436,15 +5436,7 @@ static struct folio *alloc_anon_folio(struct vm_fault *vmf)
 			goto fallback;
 		}
 		folio_throttle_swaprate(folio, gfp);
-		/*
-		 * When a folio is not zeroed during allocation
-		 * (__GFP_ZERO not used) or user folios require special
-		 * handling, folio_zero_user() is used to make sure
-		 * that the page corresponding to the faulting address
-		 * will be hot in the cache after zeroing.
-		 */
-		if (user_alloc_needs_zeroing())
-			folio_zero_user(folio, vmf->address);
+		folio_init_user(folio, vmf->address);
 		return folio;
 next:
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
-- 
MST

