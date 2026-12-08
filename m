Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704910;
	b=h87I62tc6VWx2IgRwY5Gxg1mposTRdPI4U02vcGLp/F6mzAHSckp150/zPRt2Vd9o/AR
	 Ssdf3OIuYa1TtspbdbK0pGEvcNddGWomTfe23jId72Yhn2Y1RUBTiDHwGr+CtWYB+rcVS
	 qKkXLZ9dDgvjsgv/JW3z1rJvImMiSeWuog+TDAMcLo5DvfkJqveohQ/GVUcTMgZn3cKDt
	 TU3wu8ypfYRNc0SaomWK1wo9X9d7+dt4L88zXx9yKk1Cl1HUxCzjXf5KG4URKQ3JjCwz1
	 f/VbbDBN8cyVqXISrDjJd+JgWTvqZW1iwE2ImuLCpe4huGQd+q8vfBX0GGyijg6+j+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
	b=IDF/8Fd5T4+6R6ZhFZPvtNpqbjxVFfBZ9hrXauYQkT3z+G8Xvr7OaHDfaWtao/inA31K
	 NbcfNHhIyIicHCK15kqZ5gogDbk9iJtvryaag0qcrbbrA0VlzesR7jkmDFXN2ms+ht+EJ
	 Naie4IfGpGiOgauhCchf9hO/udAWnxi5Gm+XJPzHR13PSsQPqhayE773Y6jB8P7ErR9bc
	 KFqlIu8phZtscV3RSlKkfUeZvqCF4sj1Me6l85/uDlJplHKhhr5DZxrSUbxsLa+1lIB4u
	 6vdH5YM/G2Fhj4y1ANlzW3S2DLzMPyfFsyczo0sSY7o0GMae4YxYuMjNwxmKQMCLvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285D1606A693
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285D1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51389f58cso43401267b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704909; x=1797309709; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=bkf6CWMRojzepU6nUnBhwhxIrWYHhzR9A7CHu+GeOXF1y9dEJcmptRbRJPZhVOadil
         SOsOz6Shdp0nbV90JpWb28afqoTeUmVh3i3yQHdMJaTQ6RDwGkpAbC0u+G+91zkgTvY1
         JCToO/ayXHUH54zSvMHQZ9jaUN7T2IQa4wnXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704909; x=1797309709;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=VTheLqdN1gSUob8yp05LN3BzfLBn7kE6vW3/bzLyJoAYTBxtXYDV2QawCR1yZg8Ctp
         mT21fkKAK5vabDnzMfGmqyZBZu13mbraiaPvDUEe/a9kX0GN28Ldi297jHRmUaVYCGZT
         lkvd2AwTSy7638JC0NyUoD/U5Pq3eDMLNVWFsMO3r2kCdBINwTXVFckmFDtTB1+S6T80
         Jhl6gPh2Tbu92nDAN7QOqQKlD9nb5hkrBqfEhv8NNta0HnIUEPhaWE+9NL7HF2KYcfwG
         nVvrIASObln8ZwGWt1ioPyycHM2gC18D8alwnDlJWfg6ULOj35hyRffQzRxPDARodrHz
         86QQ==
X-Forwarded-Encrypted: i=1; AL+hErHp/KvZJ0gbLONAUPuuWGkylutxd4UCmdnzvknB3b83lwxXpyYb50FXLjnmptZKmBCiQ3QxJrYYiJXQyqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+SkbYzpnVVlY1pDtw8RJ7lmLU9++UFDftLDUN6oRkVZ2Vp+X4
	+dIqgfjn/NwLT5fh281cJX4nE5iZDvrDmWrcSZk+XtQPSjKc7e3Uo139mZQJv08+AoQ=
X-Gm-Gg: AZFdTZf/ASqmJLJkax/kz7whM3YEFIJ0mtHZAFC4hM6I6Lp1E8gEiSPVn1Ky+MjY9zs
	x2OSTj2dzqfQVYh2F22RsjtuGWqppO95OUH7zPmpsywz3YyKbfctmTkB3JS5JPg2tAfLCHcBkQ3
	ZMiW+59yCFuivxd1pXBQC+mAxIIwA9fJWUFI+DGOo8j4MaIM7DJq9YS3aJxonI6NVAmtJ3Po0id
	pMpajpxdIMK2CpB+yg8q+zT4Mor4O0qVQdxss6gApnk3hQ1ywpL/9NesKQ5t5lbRSUixOCUGXeP
	vap2FsqgpeP6SMAYpxCu3MGSoin9V0Z+BEWHXy9tFbHel/+ELfXBWuSz31nciZ/SfAGAcx8mEdE
	kNEngP2Vnz6cCo7Ia66UsO2W4tIy1VIDHH/qgDQKECDWEBQBJERjjgvC4dy/NT8EZSQRYbxdbrA
	yaJFejvbD3V+kZmyMYXd4/qk/e7m3dBwKuOEwr5mrpl4tMnVZbd3zbKq0BrEbM5HCZfux/8SqjH
	nJyS4wsWpOhdEQxwqHV47qppYjecm0hiqBxuCA+TicfBT8tiqbLa3kdRunXmgCSoBItCfM0c7RJ
	hyFdIFqQYp3sLhtXdgdkHJIsGpN1HHdTmGt6sH4U1u6fWzNim7LZaJ3n+59I4IOHlScUeYnDRny
	PQJB4Hz2ysKd07Zn6vZ4f1Zhe3Q8afeylj+pbfkv1JjPs2LH/CWW12Pce3lgi74GyYja4BrppEA
	HrLNeMjoEL0x0OkegamfSBpoakOlI+/yy0VwbdZDGm86H8am0wun9GDNgLHe0FDsrcyKf21HDnq
	SbhT/6sOsuWvUJBCU65dJ3JFls/mFYubM+ukrJJUamz
X-Received: by 2002:a05:690c:4884:b0:8b4:d91e:cb44 with SMTP id 00721157ae682-8b660df8d55mr46264267b3.99.1796704909173;
        Mon, 07 Dec 2026 20:41:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm54825437b3.11.2026.12.07.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:48 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:45 -0800
Message-ID: <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

This would have helped recently with a sched_ext fix [0]. In that case,
the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
fix, and the patch was applied shortly minutes after it was posted.
Unfortunately it then was backed out shortly afterwards because a fix
for the same bug had been on the list since May and was acked in June
[1].

Obviously this isn't really deterministic, but in my tests with a few
existing pending patches that aren't in the tree, this does seem to
cause Claude Code to notice that it is doing work that's already on the
list.

Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/process/coding-assistants.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..95ee1d7a1a30 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,15 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use
+   ``lei q -I https://lore.kernel.org/all/`` to search for them, and use
+   ``b4 mbox`` to fetch a thread. Search for the names of the functions
+   involved, and for the first 12 characters of the ID of the commit that
+   introduced the bug (as this is how it is named by the Fixes: tag). If an
+   earlier report or fix exists, stop here and tell the user about it. If the
+   archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

