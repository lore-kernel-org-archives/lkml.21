Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261082;
	b=IyAHvI/meHTFVbx4TWZhPkbSYZe0Qr5uwq33in45DedvfH7+4lNmsCgkrU2S7liPo87m
	 j3hcO552U4ybtb1nToS15p71TTG2LErqpt9tXYgAAjg/95S3XCT+enevpN8kZ4RQWtK0R
	 c0eRX8Owh98xcCKhwyRdCDGsNJT2vhcJGRDhggotnBpBHH8jxOS6VH81A8/KWHHq7anTf
	 bR49FsPZGPKn8PzP9+wKLEqA+oUlbVhQNSCLz7NA/efwjgJeOpRZZr0PKLy8Hc2eMVGxX
	 o5XlUlpBehDaxkoGxPynX3hkk/jaupzXiG4M3OH8CTinyUD9vt8Uv56wnqSZ1k5LNNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
	b=s3JPfVRr4oVxGMXFbgCoaI8ehg1tjQZHa3fqFFheahzLHt5wV4D1oOF6L+dZfYGbcg5m
	 oQlNqfNlqMIaGF4MO8h5XrJunIPJUe8fi3Dp80gvYTZ2BPYsJQhZGbTF5oZleQtRWAqhY
	 eaYTsxp6yIZsr4R8DYwpicuM9Yc1xPSKLhmqIDNthYWU7W1F7jbJZcQCaKJIriISkJiFt
	 CuBkJC5btYzsdx+8ARNPJ83kuiYJkFm6P3Ml9o6gj4b1sqF8Fc1kUfUwaBYtBr2AsELTL
	 iGqUNgduiamwUaeJctujCVpyLSA2bskW52uAsDKbmpvTCPZwXKy8N1CQWO8mTidHt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FEC606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FEC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0464dd6b6so84435245ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261081; x=1796865881; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=O9cDMDr64agV5hS0K3tXmAYyPHvogSSN2Xqsz/2oD4T0WPqGo9i3lARwYbWhmvw31s
         GUgS390k1oBM3VURY+aS2sOWC65rfru92x7BcKQYbmu68QqDvP57806DLh3HNjIgsFot
         JVFyn10BvFlpjJQZvTKuU4C9tPbfeZlZjS4NzaVBdC2jmQBhAcgu1ykJ6Du/at1epk28
         G4PIOBf89QSpyhV1JaY/FCKapd+lwqfmccMU6YlJm7qnQlJnoPESAPwSHJNDG5N6I/gS
         qQOGmzQJ+xs0HInnsX1dTjmCxOwn8v+7C0Rz+6UYcs+rS1Ur9jywHJZf57AMN1y/PBIK
         XxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261081; x=1796865881;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=NpbKJom1TDuRMEGdi/Tgx22LC6AiPwy0AKezUbHsh1w7pwacGow91zBDNSj6CwwkWv
         wXW/v0xQbvUDV9UZGxn8wf0CHB+0jLzrCZdIo2Vus/5A0bkgIZGjPxZg3JdrVO6udH25
         +Z4lYVhRsW3l/fWXWoOHEog27GyDgnxIL5LTBLSgqIkvuz5BxpWOKKsoW63wWMl+F+8U
         b/jRp+aS0RvaqV6vI61WrdfYHmOC3q12PCFcRHtaEXPwVoUESP729S5ITgTfSoN3LL4h
         HtJ18LMdHfmdRcTOpJPH3tlKH9Alr70I4YlvJ3c7oB0QuQZzBuxHPZFA4SB0lSa4/SN6
         MZOQ==
X-Forwarded-Encrypted: i=1; AL+hErFyjVKtpZb4K/Q4PfgAPM9J3HVGHbIh2ilfdNnwpGbI/MZYN5ivrNVmUXPc6bV7ijSgoQ8+T5c6g4VuL5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/EndSS0f6RHErlhuq0A4GsGJi0WISkii4ouxFll/ZtjABn/rp
	HTp4tMDzoqID/Lgb5K8AaM/yrcxkOFG0Glxke2FVIchosWVrXvqVCn2z
X-Gm-Gg: AZFdTZcLa/KI88Qiaer2sfQDcu3tzBtr5vjsfghqPfptIYZ+Jvpptr+NoQMLsKQxyi2
	8rPCMv0HyFgIcPNgaHtvq13HDCG0hHYl+0MOzIaJPoW/dNTqZiyygquie40HeaNmiumxhIi3wHR
	5qvHXw/c9fVNTNn/kDdsnq+neRuQNtXnZ4F4GfAKB37c1Bper+LYEu3Z+tcyUBm0Zsvcwb/bVKF
	N+tozsUkhTX/OHrzbA09WcKoG7SqvbxKTD0PgXaTafJQ6c5M4Jh73LD8eobZfe3l1j+ujLu4diz
	xPFQVZZqPi4EB5iIzgFxfE+24zlx7w1YVN0EjSI6x4T6Hnh6/7Clzo7u/Gjv5oidaEMQ9kBrQJK
	WZZlmlGbCmZLFvbsDlC2BO1p1hlvuj6qJQ+qWX8JIja6l3knWxOOMeukZT5EYlmV6CU4P7V6M5s
	p8xtw6ipvt/Akdoua3D5u5LW21H/lZH9lJLPY/dziONUfU+F82iCZtCbj8MiXonmbuQRTgg3xJR
	zjObT3zjnh1J7CvAEWKd6+Fa53hNovDgFMjcTVD456iWlah5iIe+2H1IDPhO0I3RDU6xjLZ1KcW
	lXRP0QumcuK3XICGmDpN8rQ8J3uQBBwaIiOIM2rV01+82iIuF7/EM1NKnBDKSSXB0so9ehc4Gf5
	Bpd7sxW7VWNvZjjHkfHNAkdSwDsBZip1dfQ==
X-Received: by 2002:a17:903:2307:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f190127b52mr14859775ad.7.1796261080588;
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f18c0cc955sm9152925ad.29.2026.12.02.17.24.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:24:39 +0000
Message-Id: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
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

On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.

In v3 we agreed on a production ready policy that users can enable
without clang and kernel sources. Roman agreed in for v4:
https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
but this v4 still doesn't have it.

On bpf infra side we added support for struct-ops in lskel.
So there are no blockers to have builtin bpf_oom policy in vmlinux binary
that just works out of the box.
The user should be able to load a different one, of course. Ideally signed bpf.

pw-bot: cr
