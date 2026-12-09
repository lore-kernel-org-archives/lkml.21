Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810386;
	b=tJlLhLBNHvIZg+huyfzD2s7KL42HDEnWvq5Kpc50drZRgKC++3/1zTYqWGi5s6okp4ko
	 uRRYovLwh+Saet6uz+TEYswotHyxxLUtF0bQUqxQnTr778yaIMbhQUi842y2wkATW2ntT
	 GmYPQ8Q0jW1e54B0xZk9tXRs/qTb643YQN0v5pWkL/x/qvVEq0NGhdFQEA1yusblnCOWe
	 sj1EXV1esp9Izql49lSmsEW4C28qg1t6NnWwlUxe+WCCiiKW+W4Ts7USxMnH1szVo39ou
	 fcnb9ob7mqi8AAn1YNJxU17Wzx3vorxDrmtv+D4+b6Iki2ENjj4SEGcopCCjPYArYcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810386;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
	b=vDkLzVOYra/NZ+HeAmFDkHbcGAcKnvP6kY2AxpPxlPPAjmqKNDRVH+bijfX/lgRUhBtw
	 31lEwE2cDAsk1YhA9prhvMtRiZzgPiehryN/42TDiu4ux1H1/B6DZc3M81ep1PnOx+R6a
	 GUYwiq2q4ijfygsmWUA+Vej7pHV9u08vj9FmB/hxCMGemA10ElISYIhTjxZ3DoJolD5tw
	 jhfSjz5ZkoWywdAPm8i14+GykWBZQmIGsE34aZw/c70PjXRUpmm6aRIz5sTLggDsBng1s
	 DuI9OQNFmiVpxGrSXwUrVXFakCJGAUulOwV5DK0C8UB3cgZ2XxIvmar2YaO6ct+1fJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Xbt/OsJP";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t860Ob+1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62304606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xbt/OsJP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t860Ob+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796810385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
	b=Xbt/OsJPWgC6VDqg9l9GoGF24k3RTnsvzcbEyKwFj3mNJ6xIwA8wKopT1VfKsOfNtNgZ87
	uJ+yJJzWYvfSD0zYv2uForOjH7vwdGRfNlbrkOX0OpSMVAZxfcgGgzZECOPCwGIWU6m4mr
	aNWxnZr2dzvNQlHqLITYhK2fhNH+iAQ=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-115-a1UgCBLHOimCZbzn5Fe24Q-1; Wed, 9 Dec 2026 09:59:43 +0000
X-MC-Unique: a1UgCBLHOimCZbzn5Fe24Q-1
X-Mimecast-MFC-AGG-ID: a1UgCBLHOimCZbzn5Fe24Q_1796810382
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c540ed8974cso53072266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796810382; x=1797415182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
        b=t860Ob+1NWzQVy67LV9PqLVrr8ImlKQRKma5gSAVZwIrBcJb/dRFew3HaGv/J9Q+zP
         /UGFc+120VPmHsibDVqKN6mqwPJ4vOp2Bvy50CBD9j1dM+Ke/WzMAhdmcbCtGmUI5uM5
         3rWlRDf2L5SWPaglrIF4HuyHtNR5vXA0oY0Epi6mqfXtSZDJJfSJkek/EST4LGQ0mbkC
         fkXpFVZumm8b/CZosbCPkVhhlAFTz9VePKkOFAEpUJAqyjxsi5yo01QNe0hFrJ+PNoiZ
         jPxvzXFM9aGPOU8/hUH33IYqTMwhcQwfcPjto1CwTclVT/hT98XzEO2587rXf/IlzBmX
         z09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810382; x=1797415182;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5khDPjGubfOO2jQEuSdU6gvb7ZebE0fP03Fy4kbhEAY=;
        b=sDu9SKtGRlue8jGCAOjHCzGPViUo91eUJvZZUjVgTGRB5ocWsfxEp18fT8aH7clYpa
         jIx3wQm5nbIOGJJCQjdB1izHD+62alfryevkTcsr6zq5yIvMckNY4LrbKkabSU5IIxdl
         mPsOhYyt42pIPd7RQ/u+xYChxN1bfY5n/MoFWWTFbvf5QUOc87G7LLSBMp2Y2v7Xnp6S
         0mhFX3cOAGHK/5MfyvhoQC3l6Cxor/jlOPg30MuP4iVKDaEnKg5pZXuTlvfM8odAakbn
         H35/fb1qPJa1ZCs920c9vXW962CuiI8jMp9kpNFjKv7VWNduCfl+UvleqycLJMR3m4lS
         +hMA==
X-Forwarded-Encrypted: i=1; AL+hErGOpCrl6QweEMdde7MbswdqUdeimo+b0SiXf4fEuqxBb2tUkLl1xJkZwlKEGQh4WDYOU5Ok/ox9sEjGQ2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1BBQXEXi6049vl/MlYvLgYrHXD0u6xNwYKXSoh++YnJEK4ar7
	zrttF7Rn4VNe9ojSY1ASaoxLo5dbLPyBw+HjnVWzgnZ/Z/sm3UageO+a1yP4Rn5fHBarOP6BcQJ
	FcwGBEpZVCtlmFykj1lAbuBTgSXx7epuNuGpKYkThMYQSSkE4e5lEmqm++mCbPbwYWA==
X-Gm-Gg: AZFdTZcKTIgPrlY5ivwFgpWOYuOr7IsMkejdgIDwdFbNDIBLDfPRtwdBbbY1vXRX/6w
	ohrs0AGByKImBZZM3lu5Caj/Fzr6rJEHIG/3LOYo9SM5gveZuG3xrotCDdmgwW85ABN9Z0WsOsO
	H1mvkeaSld1ivw9OXNhc9IoAYZOzHXEBct67br06QOQuIqFVMgPGsvMnjlMPC6DgiE6xfrzFKcR
	38qGeaUYMHX0hyqLyhQu220rXde0NMIpgG1COZbRIkZ6NiuVwtRHuBOSYXXY+Bw6KwWSkYYVPRY
	F0//PfuH3TwHlzQIWywQdDS4hmkNuaDaPwav4cUiftMWuQVkyEbBDgi618E3fvooKEuFEm72nKG
	OeqhLOu1SiWUUXJJPYsm/w1hrSMHMQIEb3QnDMbFqEiJ9USUrO+KWu6a04bDf0JkdQg+PkUe6Xd
	mg0Ek2V7SYq7bSXGIkCTOboUu/l6ulI2K9bO3AYofk87HGGuGrt/CvULE8HF3sxi10RpD9cBd5v
	y4LCFwbbPX4bk/hWYYwmheTDEvxoDjeeP0vfyT7WVX8vRfQ5JjT
X-Received: by 2002:a17:907:3f9a:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c55965d4862mr187417866b.15.1796810381921;
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
X-Received: by 2002:a17:907:3f9a:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c55965d4862mr187416966b.15.1796810381529;
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98597sm63063066b.80.2026.12.09.01.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:59:41 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Yiming Zhu <zhuyiming@kuaishou.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: unlink req->r_wait on unregister, unsafe reply, and forward
Date: Wed,  9 Dec 2026 09:59:39 +0000
Message-Id: <20261209095939.2587951-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204082317.3384176-1-zhuyiming@kuaishou.com>
References: <20261204082317.3384176-1-zhuyiming@kuaishou.com>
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

Hi Yiming,

Please split the r_wait cleanup from the new GOT_UNSAFE guard so the
wait-list fix can be reviewed for stable on its own.

The guard in handle_forward() ignores every forward after an unsafe
reply without checking which attempt it refers to. On reconnect the
client can still replay that request while waiting for a safe reply.
Please put the guard in a separate patch and document the MDS ordering
guarantee that makes it safe to ignore forwards during replay.

Thanks,
Alex
