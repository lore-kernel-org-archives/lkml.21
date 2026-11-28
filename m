Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907536;
	b=kFfhCzwtF9QJj+9pxpLb+1m6WpZ6V11RGmcuajUAlXsdi4ZYA7hOCyIfYHTqDwRskYUL
	 U3P/041Xrbz65YTaIW9jCdk64bojn9gudryXnkA1MuZZXqWfZEP8dpGBdllUKKAD7JG0+
	 SFI+khLhBLQH/V4pMNH6zekvAGDhpluuelxaIHwRm4IUtmNQ0BZskHz73FK9bkY227pSf
	 1o24xeFc9usenWbUe+cS5HR96yUW9osIoXCx+Ya8xAXH1h2dz2QjQqVBtfozPyMm8+zwW
	 JnMvcD34utvu1+h/o9ak9hHEuOLoJKWRzyETj2tkCwuSGdNcEpcPqWqrSD6NC7N7Gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
	b=cKLqYSny94Ccn7pjm0cyEH/SvkE7+Uex9hTN5fekz1woJgIMiQ72YvPTypxYw5t7s6es
	 UKB7NHbf18ObLJ6r/W5jXqrynMtKWkhnZcNnDKbmxqlFDZ5yMascjMQjKd7I3PK3okcPp
	 N/dEye9jYPfJbCzdvyK0SD7hLfCLo2be8psu0JcFSynJfFmR67OooP8EbKollMkGlDBCK
	 8NDI96l68CCNzI7YhX42PAf0S82eTij3gKY9vM/5cqUKGxNSufpvnUny+1QYUWJWuThar
	 j2L02qZ+bUIqqbaXt1b/D6PgIns4LqWHM84XnsPTzIoAqIKFRBVk0eztVGsLrfCX3zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svtgDLNy;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFBE606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFBE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svtgDLNy
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-679b4ca950fso3598143d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795907535; x=1796512335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=svtgDLNy0T24Z5KTNinxGLmKpo/757HvJi66LVxlehTCjgDbAtAsqXvAP/OsELunpG
         Z1rX+yd7zc2YlpWBisULtNuGJ+K3jYr8YrAd0cHz7C2JUyOwGPzdc1lemYJdyhZZJJWz
         8obyp+zsYbMBpeh1wKYyQ9Vw9GVwlt+sx10D8m7cIXfc7/1fEj/cXdqHuybigycO9EWu
         HmTNh+eQhLlw6ZzoNOedisNfUCCQUEOJScQzekkIeoQT3PSsE9fclb8J6fYb+rnTHFQf
         FrEym96o6srEo+YU/HRzsFrgFr4RU/mEF0DXzgycVE1kKmkzv/qCYuW5vAXMJFtUiyXR
         tgKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795907535; x=1796512335;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Jgps05KPkGQ8yMY/mhPwuL8LbqaN36k4vIwKbBPyco=;
        b=pl1xKmkhYbsURNrdmxqXREu5FeRo1oJ6h5NFPj/F0N5KieOJGvlt+EzwjA+6j/D1YB
         TVCLVrWsvWgIQKkjzXVdmVU4QRBMlnIrq50QIXerx2sde1VpQRlgGrZeLDBYMK1h25Wj
         PH3WHOnXkm9VAxOmXTmSS0Zad+2y+2KQz7QP8KehuQJtnc6f+veLtyzR34LMkgNKaS//
         umieg14+LzVVjCrBMyrp23zeSUf2VyamXV/R5RMkWYAn74eXtGPsq23+7TDY/QCgg2C0
         tUuroGxpERIY3GWTzSUpT/6Io8zfmC0ifkU4uhjq24nVIPn8G4HRwAy4gavyYSCKZlWX
         G+rg==
X-Forwarded-Encrypted: i=1; AL+hErEmAh84Aseuhe/XfNhWRgmAkIvqY4SdnLjVJK6wAy97CTHryPZFJwA4/5xmv0r/i8zPu1VqyqiGMsrUfHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d40IMuZ6nmmLU12LKBEL3GCcHgRcqcscJ7/+V7JwJEXqHAn8x
	US7cxjeK0EZEGkdsawLB5C5xF/68eSAhSDy1mI3Rx2Tr1Kg3RdMjp4A=
X-Gm-Gg: AZFdTZdA2+/fThSiVu0Xzku7sV0hXokzqMrFYGqrT7NpeZqr6kEq7LBzQVyW1HAMxbF
	htFfNIzX7wRJVY3cQqzJrkLgPnyD2eeQnJL+5jBHdD5whX+CXTBQFA18elC6JnzxjRMUpiTNd+5
	FQCHZ1cYd5/U4nB2s+3UDRorUBg4s+7gAh8tg3XGsob+PlGQdUcGmuLJAWS+sIsOoSznorwEnV3
	HBBxcIoGIL8YuY3+Mni3uajut4pSB3y4ZKnQy9i1ysE++k54qosFKmOB918Blbxc8vAy3N8XChG
	czDStR3Iy6bQouLcaCvk7H+fAk3E/xSPCfoV8CSxzRqhShreoxOOfq/E6LZxDRILDKdWGG6ZzNX
	ZFN8uH51i90tUa4Wm+t6AmGKBY4nJ/mR4MpUWdG8RpZo0xwi9kaaLD535+S8SdT3BBdgJ4OCzWH
	lLdFE4hcuVRo6UAIvvxcndOpo17sLeJZKvlcy7cK27U05a22b4950GBTzpajqlz0XJXvU0ShzFa
	RLvHGIDLDoS1mte43WLzJI+ZNzYmQ0p8NkLqVSX2K+pj2B0hpVP4Dx5bVf6W3fK8cbaG4GrogE3
	aBVJPBVQNnx7F5rzIWoRJ+/ZRn4Cc4bYmMypSVQ+RG/JHXhThETUsSCIoGeZC3C1rEeO
X-Received: by 2002:a05:690e:4393:b0:67d:a3f0:7dac with SMTP id 956f58d0204a3-67df42cdbafmr6844617d50.14.1795907534852;
        Sat, 28 Nov 2026 15:12:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13069192d50.10.2026.11.28.15.12.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 15:12:13 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Shivank Garg <shivankg@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC v6 4/5] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Sat, 28 Nov 2026 15:12:09 -0800
Message-ID: <20261128231209.66487-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128225943.66318-1-ravis.opensrc@gmail.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com> <20260630-shivank-batch-migrate-offload-v6-4-da95d7e8b8a2@amd.com> <20261128225943.66318-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

The diff in section 1 of my reply above lost its indentation on the
way out. Here it is again, with its indentation restored:

  @@ -173,14 +173,19 @@ static int submit_dma_transfers(struct dma_work *work)
        struct dma_async_tx_descriptor *tx;
        unsigned long flags = DMA_CTRL_ACK;
        dma_cookie_t cookie;
  +     bool no_order, last;
        int i;
   
  +     /* Last-descriptor callback covers earlier ones only on ordered channels. */
  +     no_order = dma_has_cap(DMA_COMPLETION_NO_ORDER,
  +                            work->chan->device->cap_mask);
        atomic_set(&work->pending, 1);
   
        sg_src = work->src_sgt->sgl;
        sg_dst = work->dst_sgt->sgl;
        for_each_sgtable_dma_sg(work->src_sgt, sg_src, i) {
  -             if (i == work->src_sgt->nents - 1)
  +             last = i == work->src_sgt->nents - 1;
  +             if (last || no_order)
                        flags |= DMA_PREP_INTERRUPT;
   
                tx = dmaengine_prep_dma_memcpy(work->chan,
  @@ -192,7 +197,9 @@ static int submit_dma_transfers(struct dma_work *work)
                        return -EIO;
                }
   
  -             if (i == work->src_sgt->nents - 1) {
  +             if (last || no_order) {
  +                     if (!last)
  +                             atomic_inc(&work->pending);
                        tx->callback = dma_completion_callback;
                        tx->callback_param = work;
                }

Sorry for the noise.

Thanks,
Ravi
