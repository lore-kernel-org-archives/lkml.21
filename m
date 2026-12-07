Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653206;
	b=botOthkPy0P2fGdiWDXpliW36eiNtnkMKPbRKyO7ueUeumkBOiyL+TrOIcs5IrnCTO90
	 Jnvc3AxfnDr9/y8uSYBMSal9eSIgC+KwIMule2kVOoaAlL5vr22HL62XyAU+5gcDI+0uo
	 hICRwPq7qUYBV8qJ59Jo4xbUlzY2ubtINSNiv9NmUMpi+v4iJITzNMrzS23gaeoawrTpX
	 yt401T6hS17atDaB1G+jTdQnqVBRutSObNnYcv4sNn3+eSFwGEF7eDZ2QEvxJVUt5rig2
	 P+DvBvUxHHz7f+vcDmG7Npdy6wzrXGnI/iRbnoROCIrvnWHJQss2epw7LfSCYzoNmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653206;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=gK7aBISkFf2tOnp1oi1bejiQbebBA7I/V3jmSCQ13NnBbGHDp0fQbYkq0rDgfI1UOv21
	 1cJStSbANIMwXnRk2Q7oQdc269yBTsfO/9IXtXsxboFgqWvCAcaBy066fwVBAn3jIkztF
	 F6MNNJ+k0CCXBfIZphikVHuoyGcxw4H4NUu3uXbtS4syEDfz19A2UUKLv6bGMMXeIr94u
	 1c07VaFqiXQ5h0rKOF6914X2NW0sTRRRexnxMDTVKer4sscN1/9Rt65ViLBAAzsCjsh69
	 T7o2Dc9Iui9e9hjm90BlSuEFXELbhkAognPjwFD70gA1VrhpdQp7BMNtipm4/Piw5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8nltOa4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABCA606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G8nltOa4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FhSe71op
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796653205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
	b=G8nltOa4lwKWYER0ZGnBNfDYqZVMpZZZcBltNb4maNgrMnXrRuFzpKBNzMEpICbz4OdEc1
	wxGt+C/1JfVrLxmQ2pNWd81cD1lf53+UxHXdK17PVXbWHx/YuvfPldRqIZAAsf8P715jjC
	9ouvGtcQPhXFpRVMhAo5BxQkwdPHB9o=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-248-ZXNTdUtIOoqQpcJ59HCWGg-1; Mon, 7 Dec 2026 14:20:02 +0000
X-MC-Unique: ZXNTdUtIOoqQpcJ59HCWGg-1
X-Mimecast-MFC-AGG-ID: ZXNTdUtIOoqQpcJ59HCWGg_1796653201
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c525b02d55cso283256866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796653201; x=1797258001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=FhSe71opVIjQvf6VBbU3LNjlnJ5vN4Pe47va9G6tHjbFfJCw2E8FuFpB2LZaGbjLdX
         H2o21bPKj68FTyVJgsymF7ClxZ8oLWbe0bQDKyQuq3HVbzrfc87M8Oxfw4IRrAkOjwBF
         IfNRWvIpSLD8fJ6nEgx3f7L0VjlLdO7EyqmcDmd1loIBfpSP9HN1si3zFkETjAooKD6o
         JSBPfPQV9Qk2syD5Cm7M3q43Zzr/thyMEVVuNOdhbNTgj5b/KnCsLHziTIVEKFTqlAEM
         3ayeg4GO/gFGgtC0TuqsyS55zlKrSnl2oEFipaqakS9it2ShM8SOBAHjh7eDthHwpvWD
         1FQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653201; x=1797258001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+Q37MmP5IkhGQbvda3XD5MrFwzq+BSLKLFTw73JlxY=;
        b=a7/5cuWkt4nKPJSNLINUHFOJvE1d5VqcluHpbOY6iHjKe/t4PvMF6A0rykiwF14K3M
         oEfHkXqPGsU7qjNsaQz/2KtNXYgdkrB6e/Aq2fN9uoyE9ZiG5ZzlUeFBh2i4Be6rlJak
         jkdfDAcXFugVfpXgvLGOHWG7vg85/OoTMutjXw78XphCCffQL2VQNsIZD+qNKH++hGQb
         rh5MneEAqYuv0CXB7DSVKYYBwCnGIdeuqUZZHTyMNXzv2ZKSnQmMsiLmLf8bev8DdYET
         WmKYxmV3eWkunF9xWLOFJ7aW/7QtmlJwSp/UCMySG7ZXgHImIE0sqW1u7ij2JOjsVYrT
         7U4g==
X-Forwarded-Encrypted: i=1; AL+hErEurXR+oR8fwtMZYreJM1YSQXTOqq91SPo+3WBLIBgTDbA2SiXoW/0NjigVZ0pVKKddoB/WLef0EOyj8mg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pCz8ecP96F52zjdZlNJTFew9gYezeDWnFLHMN/63SGSW9IRnO
	41RNB4zWUMCS6HUpNUDAXOaNL0JCaadFeLdk2BlDBjo9Peemp9JyTXPMM2MsnA3JEZ2+PfmCCq/
	+JeUp6Vw0zDgX701+hRGlkKXToe8vfgkFNEmcOLOcRcqlxP1mRa+yKHJNVqimuYdOMg==
X-Gm-Gg: AZFdTZeDuJfrnaMZ6ujz1In5Y7MhMHUe4/jxdtGF/UIAdBdwheNfoJYCK15Vv3b2kVH
	6kIu3OCDisGaDFcxeWr1n05sSPUwpuyWI6k9QRwV2tir3u4zN2Q4PdV+OKT2dWM1XVoNcsPfkrD
	E5EqKg4Xbjp1B/H0rVeLQcncgjUm8F0HC+6frSuQMIJXvXUDv4c31Oyz86V5l5HNZGW6+6iWk7x
	C5ElnDeGGdhRKF80zMjBXWIHkBKH6DRctC9u+x/g8DG44Uxkm81dJHBU84hE7icZ+/+TlOCkVt6
	jhswQ1T4NcVE4Qzu6JLx3aGoej5rfPLzehuue0VLLU5KXdp1omljmU2JUZqd8hbuxr3FbBtR++2
	WRhLkuDuJRV0pLtdMXQzVQitCTIf+1oWDQQ2592GScGDfz3uqxL+ZACuVcjYKAhIyRWMajyb49F
	1CQCctHs24SBlDfQLSBi6Orqv9HUOJzWlg01F660Biz5Sc94C71yb3sfauUDWoUmSUtxz5J4A9o
	qY+ygOANtouf/pE7t/TlqQs1X5GwInz2mS7byeGEo2JxTJCQHJL
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645889266b.1.1796653201599;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
X-Received: by 2002:a17:907:9454:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c5261ecbb98mr645887866b.1.1796653201226;
        Mon, 07 Dec 2026 06:20:01 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2167sm3098801a12.11.2026.12.07.06.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:20:00 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
Date: Mon,  7 Dec 2026 14:19:57 +0000
Message-Id: <20261207141958.1560962-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com>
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

Hi Xiubo,

This can move an in-flight balanced read on a surviving merge target
from the primary to a replica. If the read uses a separate overlay
tier, a subsequent pending merge in that tier changes the PG interval
without changing pg_num. The replica can drop the older request, but
calc_target() checks the resend epoch only on the base pool, so it
doesn't resend for that tier-only transition. If the merge is
cancelled, the read can remain outstanding after the pool settles.

Please also account for the target tier's resend epoch while retaining
the base pool check, so reads are retried across pending-merge
transitions.

Thanks,
Alex
