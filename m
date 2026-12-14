Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256988;
	b=hwYyG9X2mLBb7pJQnTelYjL5M5Aiekqf/p6SFeY+5B3IBJRnzLEJ6TlHPZtuL73Kw1pq
	 TGeXpfeVgihzGcg+6Mjs6dpTEplp3WGdyRwX6W8LOcRInCjv+GDJTyz+/jQCq8pya8F32
	 jAcHqpTJ1WB6Tiy0yvlcE3J0BAFFWSRjSV6dfqtOIP1Vfw9mM1XNCdRlz+rBNXvAD0Ipn
	 4539ZUb7Kz/eV4EO3qRBNtNdKborMotqb5d+Dy3JtikzvBHhwkpI6XFW9OWWdBi5gb3I0
	 omN8CDxHYtN/Vn8ZBdyqfcSaeHSF277kZwLalYPBE8+rCLDDoq+T+Zf1ynOGaOGb/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256988;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=Ral8LqpKIeFCRJadGiEXOxMSoUReY2MdgVg+jA7zAI9ssRVwUfy28sxM6NWiSxT1CQdE
	 GH+27DgYPTLplrHvAfuotz5lQ82wBjXJXJpyv1QD4JRTDBjXCL8xkGmv3KPBxsf35Eyn4
	 V32MQSNTrE6Qa+JP382Cjt7W1rjhhEoeikMH7bV7deafO9j9K7QE/Zm6ZoAI3k3pYWHZR
	 L8CMENn0g/LHuCC2z92M1xSNIsnaoSOn1V+TyIc+juzplhCdfuw6Zc77kpw2f3PXOMJ3W
	 MfmSrhZjkntiBN2ELoCvWV0tdziNSrjYv9sI2y/OjCpIFY5ugTyIN8b4OBCHlkRFRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4vnmpl9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pvVYbDQp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1304E606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1304E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4vnmpl9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pvVYbDQp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
	b=I4vnmpl92f6nheuvfyQKQAytLX3Ts7Aut9Pj2Z5UQvIsSdiu4rb2pRoUP1sqMsZaUdOqqD
	3q19oiJrbHfgeMzykZAfRfmBQxG3G57pYuFUyRYvymMNXHFsYQBvAxcmQBhA+zync0g6bV
	cQxtdE0nPkz3PwQI4hKvk5KSMOEMhY8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-AhqlIRTHOCSu7n-kIaPXVg-1; Mon, 14 Dec 2026 14:03:05 +0000
X-MC-Unique: AhqlIRTHOCSu7n-kIaPXVg-1
X-Mimecast-MFC-AGG-ID: AhqlIRTHOCSu7n-kIaPXVg_1797256983
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso26743815e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256983; x=1797861783; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=pvVYbDQpnn/F4gIih1PwoaJTL5ZjcWLSSUuJliTnR4ngtI/tzgeOr4aDie39IuiQ0e
         95wI3RX19VzxKnStd8uRPajCOT4VJh2PrxMJeljCKgycyMVZO4OfTrhzfhRB9rPDWy0c
         8UeZZ6+9NBijKwH8TlELyJB10qHMzTxlJUmTuWbuThkGVlEU9EKhvHvFieRzT65mQJH4
         q/2nADBhzap45fUDNUke/An9Z+wchlvtWq/fwWHguzp7/L3FXSJMq5bKBCx3q1UYNNrx
         K8hK1B40nZ0hQ2ckcJpiXtWRVyaXrKYUrfV6MeOzo4tofH5JZrh/aKN3PT2wH00KEYqV
         6BHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256983; x=1797861783;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WNWBbfTiCIvzcVZW1jzL342oWuTTbrZZ1Tt7wUTL6Y=;
        b=fhJyqRqY/aJ/WVbYp9Dl8nhcVSXwj4Dwdt8oNWkyP3uAMaecMJnraYyyEFEzOTvfiW
         9V+lccBhp0OtsLWuGuGh+hg21lupOtkClFcZPWezPMowAS+YMwc0j2TSFBRpoPLXqCz5
         SSx2wWb6YRlNElgqiKQK7S6dAasi7AykfcvzFuKUntbWLSbG0kQ/0lpGMxnnuZxNmD6Z
         cByXd6qifUWEk/HNDxqGI7DcpkhYk/WKo7LtfD2xPlSlrWkH9SKyZnujfK03d5KVJtEr
         /DGnvRxWxLLoOzp0sy7Wnl/Xj+0LbM9MqNSjmF36oFlbbivMeMRZCNCnOqpL9TrSSZXN
         +DAQ==
X-Gm-Message-State: APuU4Z8NWuKhPt11Vpqz8QoxKxIinfD4AqqRZcI6kIRD9Y7XlnZheJ0t
	e9R0S/LbavbofJ++Yuyi0ksAwSsmY1lUEzJtXIqEV0svPwgr8/LXP2IQWaxm7n8yczi7XBfOJ13
	Yzq7rPkGDc+aVN3ZBCy1uhyECd7OzIIKCuIVBM9ouZAc/lJDpm3f67qYgUNnbwmxCPJnGqzFWRM
	U7a1RxSJqmXjfi/MQyNLvJ0u5/upLr2cGVBcwMWo4k0r0=
X-Gm-Gg: AZFdTZdgS8mYvD1ikHSHcVAChf/v+t+deLrZNvebk2iC0zthqcoplvKjicRGBiYcT2R
	vG6lBqqKgfERpaEudYu1Kq0R3hSDpLqGL3zPitZQ9BAww4kESDqLiQxVNK4DNGNWTPOMpWp5qx2
	iMl4QpEDGg5HQLc58QUL9YgfHvFlUeM/uL6tN6/PGCkqJ5ah3pVwcivwUJV9/E3jwP7VG5DcDM8
	8m0AgASoRDmEneJbCmRjINOJGugwnWPVgUnyXpQ8Uf3hqqv8k+TdurpJ06ZsiWMcv8/rVUH/wwi
	XRPJsob/ASomx5lAjQQCtYjcAkzGtoiIBWAXX/6fJJC8VTayGP9c4PsmCp1ehDKhMpdcwKWLRCb
	XvvfqgpDJjkZMCDgkeS0uO5vVZ+W+QGBaRsidVoiDug==
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46492035e9.11.1797256982632;
        Mon, 14 Dec 2026 06:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:19c7:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd83a738dfmr46490875e9.11.1797256981893;
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm259628925e9.5.2026.12.14.06.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:58 -0500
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
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v12 05/11] hibernation: clear zeroed free pages before saving
 the image
Message-ID: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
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

The restore kernel can use free page frames as scratch memory. Their
contents are not saved in the hibernation image, but their struct page
entries are. Preserving PG_zeroed would therefore make the restored
allocator think the modified pages are zero.

Clear PG_zeroed alongside PG_reported in mark_free_pages().

Assisted-by: LLM
Fixes: 9be4649ee477a ("mm: add PG_zeroed page flag and buddy merge tracking")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 2b32d882da5c4..15e308cd3e9af 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
 			 * Free page contents are not preserved across hibernation.
 			 */
 			ClearPageReported(page);
+			ClearPageZeroed(page);
 
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
-- 
MST

