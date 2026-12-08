Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722143;
	b=XqzkrmpAVcol+lSGejs6PaNZ6SvTrj/lsJAeMCPKkZyc8BJsghYKVZjjbRcQGruxy0rO
	 swJJzdgXrU4aYn/RukxuzTt1/o8mfrpo1CADJ0xmTWqq++rY9h2282FNaJquapuhVNqTA
	 lwdoGCRWCDiQNf/ERivHmd7kzb7iyLp4eZWvTO8ZisZwpsRfDRJTfViMF529sUmDty7/2
	 PQHEwhDCCFmAE0yAcujh3QUmSuXIjdA9O77uLU8+cKS9xlqhSmHLrrIbtDZhG8YzJ1QZc
	 5wmgSfy1c1L2Zk/sPNWGky9bhhrKlt0l40qxqCWVWUOHnEFTMefqCAnfp+9FUhbLG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
	b=zMAl1p0Ir8ImTPRMJb/0VYyanmmXdlg6RZGETiaJeBUG1qdZPbP0O8db7WAoQro9Tot6
	 3Ug5RWPDFG0Rfefmy/yWczRB7mEJEjVlwtcI5IdRW7rgbeE8+tigwOa4QvTAmt5pUVjR5
	 tfo8ZTLf56Gc5YhNrj0Do8elC5R7rWhZho897V8SxObkRe2eHvwZIxSv5RB12hJdGeOHC
	 IKBpF6jzlRpGRa4NrXxVuA/LTYj3WdFWC6ZQiZYMwBgUGlVBZzzj2FsAgQiaB7rJa3UL5
	 OPDZyP615EIQ1pJVfbZB834xMZ1YBYOHhuuWPyFu25SYA8gD+ARKaMKZbM2qT7fMQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRrZebFJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7C9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRrZebFJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso1921785e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722142; x=1797326942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
        b=gRrZebFJ1aRjuEElhIemM0mgDKMWdSMasZZGga+NhxhRqHinGh5lBZZC8Dqb7UTFGW
         faT3xQXRkFwMFMRBCZYBMAZ8z7SGeI4xknXR4/w6erdZpGYCs8q4eq7ajaX1Akwiuc01
         e/WmL3bbSKNwBcw7kSs5ksPZeCt9jtbRnSZzJH+L1OU4MUJc/Owf85TUCfePLTuVBS1L
         +7q5z/QbsyJaa8ajJIY1+3XBmUH+v6VnrR5Sh3BPlzO10DTBLkGGGoPBiBF3MCms7Wn7
         Z419/dgKpLcY60DNZiVkZoGflUC2rVjkprkkko/y/Mqxx13v7vNHK6VPxvXUktbg3jo7
         p9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722142; x=1797326942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
        b=ty0VIh5rAlbFLncoxJTQgxMAZ/FFJDcKH8Pxw9OR01oLuAO3U3JML7vlEmxM8VieLk
         7RCTWRUR95RGodraMb8aTdusDTvvqlBXyAG5MkE83g2ssjIadLa6CJX1JLGtVUlcfCb8
         1qxGLci5zk0VP8rcF4BeS0r3+lpNTMztBl6zW/d1Aw9xPCW/x4hV7p7QjHkxSBCf6YQg
         4tANoHS7I3ZTDk0Dzabg8obqlQq5odcqHBxSBk/Zv5W+wWjmP3QuJhiMx5F9396wF9tz
         4fBylRFydgDy+ESMv6U5rJRJqJncTztQn5s6vJI1oxqUlExe2KpVsq4Cnfx2HHsnjn0t
         xhAg==
X-Forwarded-Encrypted: i=1; AL+hErHmdHeUzlPvEiSPxbxtWCSFr5etzXSkg4Mq07WhyYDnCLpLM5cRkeJAV99bZOZAHLIVM/NKrjp/eosr8+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FNK1LMBgvmxXQ8RSaTo8OUDewhUP1MseKG63CdpH5d0Fjha4Z
	hsnv1mBrCLAwbVxJxi7cU+a2uyYkGxIcNRJavW4+OFfHW+ySSptjef5x
X-Gm-Gg: AZFdTZcswgdVjEEc4VneJ6Ju4XfiJ7yOb4y7xQJ5ARKM4ZFeJV902lDxAFLqa1gJU2x
	EZHT0sA5sm42dxDmEYMnOR35G1U4HdlSuITarPnHdj8ZIEBsAZ4oIx+WEFj5WQY9Gh0HeimL4zD
	dNXjjkSs1t4UvXEBoBUyf38q9ouv5pIKX29tlJuG8/lyxH+DxvLVBBuWnOThNS6YI6BqKmZrMDD
	6T17Cv5M7grqHTBJWHzob7ng/r9lL1IiPv3vgzLfJvXJNsXHD0JQvKCByYioP/YYbu/C+0gLfQd
	suVBsxwUiM/L4GfpUQZ5Vy0+6fNVUl02pax9MB3pfKRNpWeUgww5QCEnOzgzO+2GsWK1OCZrHoT
	CDzmJ/22NEkiecP2gN1JzHnT037WHIvryY58e237GXZumdt0uI9KcUYynBUMY0ptrZodtjVdKAC
	KuJYlwk8UHfwTRgWsqpxi6VQW2SonUUt3rRUcpl2MceDj83GstrD/SJb1lk+r4wqPXf7tJEldF4
	tVnpb+sC894oSRrTQOTcHoHSVxyLnGeaj6kICftUJFXj1DhsXKpEos46imrDlfsjlSJuOxLNy6c
	wwizbpw0CcAJI+6gtWmijVY9ZoOdCGFeT03haVUiG0uIX1PfmLcCDk8=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr289767315e9.26.1796722141628;
        Tue, 08 Dec 2026 01:29:01 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm71121295e9.2.2026.12.08.01.29.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:29:01 -0800 (PST)
Message-ID: <2b8e7a99-f1cf-4bf4-a312-1edd114c3148@gmail.com>
Date: Tue, 8 Dec 2026 10:29:00 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm: shmem: poison the full folio range on swapin
 error
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 6:29 AM, Baolin Wang wrote:
> shmem_set_folio_swapin_error() can poison a large swap entry, but drops
> swap references and accounting for the entire cached folio. If the large
> swap entry has been split, the remaining entries refer to freed swap slots.
> 
> A possible race is, initially, S is an order-2 large swap entry and the
> swap cache is empty. On synchronous swap devices, three swapins of the
> same index can race:
> 
>   CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
>   read order=2; pause
>                          locked order-0 folio
>                                                 find order-0 folio
>                                                 split S -> S..S+3
>                                                 wait on order-0 folio lock
>                          memcg charge fails
>                          delete/unlock order-0 folio
>   resume with order=2
>   allocate order-2 folio
>   swap read fails
>   head S still matches
>   poison only S
>   drop refs for S..S+3
> 
> The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
> use stale swap references, and freeing them can decrement info->swapped
> again.
> 
> Validate and poison the full folio range under the xarray lock before
> releasing its swap references and updating accounting.
> 
> This issue is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
> Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
