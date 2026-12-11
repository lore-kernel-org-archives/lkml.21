Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019667;
	b=UmqrK6SuT/zRtMZkv0AbmL+eeKaxCCqB67GPZYn9O9XOxR+MHT5VXAbbFD8e2/om+K+8
	 EUtZ8a+tBopYKcm8TWSQHw5KWyLMKDgGl4Hb6TpMYTAuEA5ksoPFgWSD5ypLeMuf09ME7
	 DD4Mgqy10jbqRPZLvKtI1KrJ6vtYPcDDkcsggt2Rl8NUM0WpY4eNU31rdTqlQR9GYbNBR
	 Tkkl7whaFWoUZbQccPAbPj3QluQ95tYvDMpuSYmIMD+yJvvkHgpzVkRaWiWGaqzgvLR56
	 p9VVGvho/HraqabKahzyt/9Q8OtTVMcZG9xcwQwv4Ur0t4Qx8Ji/IAcbXBT3/F9DrTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
	b=ARrn5DONIJgkuYfAXRQcNtpQz5GELAIK1lxnutE8SjNMpOHls+vIB50aFQqgQl9VyHl0
	 vPyv874tOY3edA1bf0Q75bfY2D2TcBNHA3okgstJSnkoCCxi3bpcBpr9tJ5YBIndVJWdn
	 Jtm7ggU4rvMiq3Sb9E/+FBH90p1c9O0B/Dlyup16Sf5TO51GuDAn0+ixfvPuBqxYfQKrs
	 4VfcottRzEoO+CbucawgzfnH53tW1oPbbMcw07QwB9YXInCm4ZNwHORZ4lTvZ9hGNgr7k
	 Ic4ABM8jZZcVHqIadI0G36s4xpbA4i8ilJw1VHbWRO/4d3Y2eZAAhD+CQDWsh5I7VFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0C9606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7509065e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019665; cv=none;
        d=google.com; s=arc-20260327;
        b=nGN/NHuk2bSNN3SqgsLGnDb6tFU81CsdSx0cFMwIkFZ/mioDLGNMBOdsV8Sbj/d8zV
         pLDOvgYTRrilAAi6AoPI6uKk8KeHHEqyxW4LDWgAf0f2o3WS9kE6NlQyYh5+d3A2H5HP
         o5acfipKlSTEgnJDUkxznPMgfcjk4kaa0LzdOL1ItyTgdxRvwXBNwYcpXcMyMT1T9KNW
         mGYqM2qm/IFU+XCJupVxnxk1oA3n2PIthnZAJAsaW3XqMX9lG4wMUsaOr5SvnnfnBBYC
         O7wnq86Ev+bh6ougAbHyIvES65QMAJuKRO0TqtMWs529Fg3Md1zpS06d1haxRjDFePyf
         FfTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        fh=3pHVVTjlZkMrnICISUjg61JShpKDmD7pvCBnJPbskCc=;
        b=ZYYSqjnvXOaq/741JzHxIzkOsxQD/zvRz9k3P0Hl3BK6BluSPn+V1k2Ib+ZBofpb4D
         RBHEq1wYWjQMW/cZFtYkprWI367Qcz5l6XKgtudyGHanqYurjVzCuB1dVR74rQ+12pa/
         rOnzrxXwn4DmD5f4TWAQPXxysgKxijVjVfJHPOmgmDNblOoyMca6oHO5DCGCSm3O09YA
         4mNAzbtIoVJgOL+KgOYg04DRbEMcqe2fldkv7qAxpb41hQmSuo7wJu3yerA77grhv82X
         13G6ssPGNXvOe3qKw2i2FB+kpmHZP6+/O5XDABgqKdsw86Cap4WYpbAJiNe+W9B14G+o
         zxUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797019665; x=1797624465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=TGJbjBVtV1i6tGtUaaN5GzDUVDrb0i+9tNVL8ZWTYMsxLyOre2y+dWRBDuLCfM4nfE
         +zkDe/oEfclk0gHiLhZH9AYd2EoljWwLp+EdqfAMXv+3DvaScfP3sAz1xaOno0d/WNkt
         Hzl9phDMFcdm6PoSY58wgqnLYA3ooPxCKEbceV9KR90Y2RXd0yIXtXVp3PCn+818EFFw
         Bw8P48+dtcNK5TWQTSPs9tJs8dWKGufgtI3MU2HK7ljko9PIWtZVjc4Nw5LhW7PqQEwg
         gURPql+28l600wE+e7MUKt62VwTAzzgIIZA8sV8jLKLuZwhKlGUDqm7eX5slbQZLm9rI
         UWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019665; x=1797624465;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=GyjLv0xCa+CZNxO0BiLHTR1i3+XtltQFD7e1NcdZhVqJ4qdDBv4FenwwCAot3yLsDg
         EW5oUwl0WdN7vvb9mCIXFr7oYChtdLxdSX0G/J2FDcKE3MMDc0g65l0E085j45UfrKdV
         GXt4/bIlv5bJlaPEVRRGlOlcDX8zvGtVwG9C1OzZmkj/b7v5At08hRnHfyVB8sdijcVh
         fnIhShhUElpwGaE6OET9brM1ZlAMVe2Y6og3YNBM9dojrSXe7TOaPQ2NZhyS8TgGxDTe
         xMAP03dkfZor0MeT+OcpiLyzy7Nbv8kXWx5etz3jDdwKpMKZFW59iLiphBDRCPa/YX0m
         j9+A==
X-Forwarded-Encrypted: i=1; AL+hErGfgxjC1E8vy+4TmwLiQVouMAx9saiUAB9NlichRvwaHZjPdpURbgmyn+vOGYFhAI0+RitmUj4yiqVLtcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D5wL/0Txpgl3a3HWX/Un2ItJauAMX4ayQDy8e817HpIHxcM5e
	Cdfs0wH15a5skCEvC7BOuvalzynfzRMtlxDyox8DJTsviVITjF0kcTewliBIbwtTve47AVseSVL
	L5R+0tBnKNDYg/Hq/PsN6+dX2+435XVz9yO6Y+SKx
X-Gm-Gg: AZFdTZcf/sxUC8aLWrhKo56Cm4Lp7ONZdsA0Aj55BHZqiuLZMX3jVHdhl8yKAqpyXTX
	lpcPMwittbrCdjYPs129hIftJkhfejC5wjeR9+uwFxzJmpY+RZ2FUmKu5U1JtXCQsjDEWPQk6jq
	b16kl8ot8GkMo5E8+GkgIK22OkNw1lxBEdAlyb1xUIEck9sVBFJ2B7Ic4JVVt+2oIv07WAloRXE
	PMVLfUWUgdYbCFSZY1cuCvIDl8UKKviJugwJg1FXQLKgXSjcaJ/SS0J0Ubu0OKKrz9NZB68spbU
	1DP4T9nhESXpZIBqRt2f9P/Mapp6ys8XerERo9O/7S7D8xPNzfhF8g+oGY69J/ODLGqs56Wu0mG
	ltZqLoW1MGriWbyjJzHOxNPY2aL446FTDBAhkK0IpUUvXLa9AOtboUCwQBYw=
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id
 5b1f17b1804b1-4bc27a12ee3mr75442695e9.19.1797019664950; Fri, 11 Dec 2026
 12:07:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
In-Reply-To: <axpCEDE0qg3Q4EhS@chrisdown.name>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 12:07:33 -0800
X-Gm-Features: Aa3M54ope1H6Ph3h_BmwrJvn3eoeX0J35DxeGHuHWhazBQaklig4WpKJBjYzAQk
Message-ID: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
To: Chris Down <chris@chrisdown.name>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:09=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Ben,
>
> I thought I'd chip in from systemd(-oomd) side. Given the title I get the
> impression there's an attempt to instil some amount of similarity, so I
> thought I'd have a brief look through and go over a few things I saw that
> are a little different :-)

Thank you for taking a look! I added you on my reply to Alexei in the
cover letter too. I was not super familiar with systemd oomd so your
perspective is very helpful.

>
> Ben Gardon writes:
> >+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
> >+{
> >+      __u64 *last =3D bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
> >+      __u64 delta =3D pgscan;
>
> This is a little different than how systemd-oomd does things. In oomd we
> rank by reclaim over about ~the last second. Here the window is since the
> last relevant OOM. So that has an interesting effect I would imagine, tha=
t
> an idle cgroup with old reclaim history is much more likely to get killed
> first.
>
> I suspect you want instead to have the policy have its own periodic sampl=
e,
> eg. from a bpf_timer.

Good point and you are probably right. This wouldn't be too
complicated to add and just cache in a BPF map. I'll extract the
consideration of reclaim history to a separate patch to make things
simpler.

>
> >+ * Terminate an eligible task in the chosen cgroup. When memory.oom.gro=
up is
> >+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
> >+ * recursive group termination to the kernel OOM handler; otherwise it
> >+ * terminates an eligible task in the chosen leaf cgroup, retrying up t=
o
>
> Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=3Dk=
ill.

I'm not 100% sure what you mean. We do honor oom.group=3D1, it's just
that the kernel handles it, the same way oom.group is usually handled.
The divergence here from systemd oomd is that if oom.group is 0, we
only terminate a single process versus systemd oomd terminates an
entire leaf cgroup.
Not sure there's an obvious answer as to which is better in this case.

>
> >+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs=
 can be
> >+ *   supplied through oomd_policies, keyed by cgroup id;
>
> I suspect like systemd-oomd you will want to only honour these on
> root-owned cgroups, or users can omit their own delegated subtrees.

Good point, I will remedy that!
