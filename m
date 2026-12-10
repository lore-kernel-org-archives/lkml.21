Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871928;
	b=GSRyjQ2Ql/aaS6EIKRktzr/sUnrCuTFfMEtIET3GUuUCf40/4qixbvrazXlX9q6iTp1E
	 89NvMF2dzPWoTACQ+fsx6Isqd39eTiydtDIwNoCVOU3wDMC2b2F3EFugg+efzSQaTIrW3
	 9eUlEeGx3CxtO8f2lvk4Nw5K0e2EMccXA/3LFrJrhpZtLabvStQvJqbXqa5s9H1UA8UuU
	 KePGgToE3TpPVISwf51QUssI81uiE0CrKhUgOI0B+qgnRKxM+1bkwVRX9fbKEebM9Uk0i
	 j4lKz5/GekashwEwATo3NZ1XK844H8nNWXrs0ajYWDffUgHbnjWavYP12+P+qH19jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
	b=Uc4R8JnjkJKtmh/5CssnLn3muZ5jUwrkj//szmDweIy2hECV9xDXORQfIZ24PQQYsV+g
	 XRKm91RV82RWhf1RLEo5PAGgWHVniEjkusPI504EWMLpLgwRCCf36fFDCeD22LnzoLUW+
	 0hn0closxtz+Um+GrQSAdCme1P5pvO1fzb3iiQqNq5DWo4SgEvSosoMft+ikb0UxrPzXA
	 s6ar6BipODlSKrjThQ854Ck1oP6yndg0WSRdNGbqdHOUEDmz9HyHeVtt4ApQg0ZYnXz7w
	 WlWhaJ3jf+0oY/Qq+eXRB1FvAAg6iEc4pgLdMxH+Aoe0NxkqTDhDFEo0N00YxxPI44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lQZSe8;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6D6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lQZSe8
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04e3bf46dso1800675ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871927; x=1797476727; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=e+lQZSe8h6a1Xvm+cJTKoH9TgluXQfwr9bzfLj0DEo4OLwAJ1VLFfF724GVEcP+9v4
         sKNI6/Ps6mKN1RGPqu5q5qpkGuoQFk11Wy1QentFywlIraAGIep17uImqva8iGsKEne8
         5Wm65N6+SqOz5dsdGzkpYwK7l2zu9MTDxRCvqkL11+dYpHIrH3aXq/SMBw6oTeJXCmaj
         +6T6/OwvXYw5sINPaCWnZQmsaJJoZt5YvU6bmVPcQgiStdhmhate6BbBI0q1kTuxnl7I
         tOsEDcriwRmPjC5mp4vOIo8vBfVvQpGMAPp/ZRoC3eIyeqQUKmZ3VE7Qn1li0dd9l8dD
         JDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871927; x=1797476727;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
        b=x1Kn65WWBsWApmW+NfaMpiNZNXJqmx9N52Pm+0oCGUwkHAXJWri9b9MBO/N1N3Gl10
         /dvwVCTpwW78vZM6qD8UM3CfVWSERua89BKxDJdiSn1v/3DhNBJAWbJyrDJT3uUcvYK2
         L58tJ6Kr1fcGbFG8WNngG3zvMUXERYMkQBalfsjjt4vC8uMREzhBeF8Dn59JLji6R9Ni
         FUgMhOWV/CEQSYxP6bHs+O3hLgvq6+kSnJCENxgeJJ3zXH9fNWohDJr5xtJU3UjU5GQ0
         f6LV2P2Ao6n7rXEmPbuTHiKnKf0oCVF/bI6eZ2OL5/AGS8bEx/vYsNOB727tbI9BaqdK
         axtA==
X-Forwarded-Encrypted: i=1; AL+hErE2S1f93Mj8+FLn5hzT8Efa48HP/I8H2yUlJB3cI46ZUu2qs4CEBVi7sdRq3Tt8YHldT4QvY7UvLEPb8Bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uECyQW2c++dUb5dYW1dhxrXL8xQOmfq28+ed/JJm0qusuAYRKqn
	tK0rj6nKvAga79vWTAb9DGzDWi6nRIQ53RJiRMfo6Lqq35Scl+60Y07h
X-Gm-Gg: AZFdTZedT1PhHlX+YrPJL/XPDHuGXfrLGGH4pvJHpTlXRjJ89HOx0OJSgSz672SVt/j
	CeGg9+B23zD1k997kpwiPmahvKXVuXr15KwO1TyiB7/bFynjXr/lWKkshFlri7SatLphokIks5z
	uVRxZjEAgo1ZPPPJBsLovHr+RGHtF8ZrCt7UTQxwpeHKcxIKVmfh2jMYLAzhVKAesd2NEaj1gCi
	vYi1Lguj95SlZLebox0kvR5sX6nHUHSjzhwo8CD9TQYK5m8bHiW7iCPzHshkv+o7qidPe6X1Ifv
	qBi6L41XHfSFTwyFJ5DjNPuL/OkPGq5BtVhvC9l4AmdAgF3s9Ywgido5XjPHB6EA2vnHGjuh9b3
	PfhsguWal3BQc3Cm0bJIuOCr0otYK0OhsWHKE76aAsdxmx95GXQLLBnDRt9yBbqQhUhUyC+g1nz
	pnmSNzDWLwIr4aS2Ws8mkQqzd3f5Pbq7P4Ah6VFqGZGCzqeCB2K76UQZwmK7GnPUCKDYB8bweHu
	+ZvHGlZcMxnRUuDJGPgBpMKybDfyS1U9sR75iEboXq7DVZQ35Gy3FWVHJcpdZcMpp6KGcTiSWp+
	idAm10Y/Cha37DKJybIgT61ROQGY7NPZwV9Cv6rpxn2ze9+C0kzqFK3rX8CuiBWQBRTU/oB3diO
	YY6nwwrqxXBgq5NYuq9HEeV0Ex1rKRQYAaQ==
X-Received: by 2002:a17:903:190d:b0:2ed:ebc:460f with SMTP id d9443c01a7336-2f42c42ad0emr54399495ad.33.1796871927337;
        Wed, 09 Dec 2026 19:05:27 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm28371365ad.28.2026.12.09.19.05.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:05:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:05:26 +0000
Message-Id: <DNGPXR3AYFTK.2L9X9P3QCSQC7@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel"
 <riel@surriel.com>, <amd-gfx@lists.freedesktop.org>,
 <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <bsingharora@gmail.com>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <yonghong.song@linux.dev>,
 <martin.lau@linux.dev>, <song@kernel.org>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <jason.wessel@windriver.com>, <danielt@kernel.org>,
 <dianders@chromium.org>, <kgdb-bugreport@lists.sourceforge.net>,
 <sched-ext@lists.linux.dev>, <linux-mm@kvack.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 01:27 PM Chris Mason <mason@kernel.org> wrote:
> - Patch 1: BPF thread walks.
> - Patch 2: idle tasks, which never get a new parent.
> - Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
> - Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
> - Patch 7: a selftest for patch 6.

Applied patches 1, 6 and 7 to bpf-next.
No idea who can land the rest.

