Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184709;
	b=DEfrfvAo+VOhxFz4DqNxW2O3VKex5r98fSnoJoHNudMn08cej5kJA4iIZA03kiowxP21
	 QvE2eo8jafsiXsY/QM+RJExWnPsT5PGY6cX5Zpuw7jmeu4QvI6nTWedNMvKs9sIbrPb5E
	 rQksJhvIVmYCPjijJNKsLE+edTmLE717wVRky/zEq9ycXkoqedBzuc3NaVaXy+/mDvD/K
	 rb+Urtr+HV9XooPXhlHjsrfMwreA8Gs57goQ9Gg7J9FS0gcmzKWePohclLDxFVcqy6Id0
	 sar4oBGkxXAY8tPVZltrecMnJ9UoNhmpmi84gr6jPpN4o8OKFO4vvhSIQb2OSUO9BHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
	b=ZxpHMcGovs/lan4w61EdMjqvxi9qPwXHgru7Unhfmsj36JYrvm9RMYzHzmMaO9Y63Bf5
	 AtWj+mbpanrmtGc9g7D5jfy/8mgizOPI5cKvUVqA75YjqXY5HsSpcuH0DLxw5JYn4vMvl
	 VRzcDboGCLJRz00kpGYH9JdcFmzcolNL4mhtIdEBiEulJdCZYAAZ7HlpafyZAm6P59Gfd
	 fTB97gvB5lcwilEZqXHCMhX/2skdrrzp4db7rlXv2B5h97XB9fTcynrh1PHU+/xubcv46
	 IJyJeqJk6Hpbs9nKFfdyyY5FNXiGQhJRt8ubZ4w6rbrZh0DYVl8XjBKir1ejrX9YLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJWjro5;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51351606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51351606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJWjro5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5119078a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184708; x=1796789508; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=RMJWjro5qQGijKBSdKvW8odw58KWTxxNITyUHhMysgVFyAan0D97SVBsSoRffCrYXb
         Lns4Ipy/glrXI0NiWb9HuldyphgFfZ1w28tkqSnq2KzYW88FhZfu3R9e1yCoLZu+U5/Q
         dZZH7EfjpKi5P3kRJjEDFIPwyRIlMR4XhrkgSZFgjzZsRUjCJq4hYJWUuYYt/sTfgEpT
         Vsp05Uq+sWxJy4A+b62BvdGUejPzkNnyg7Y1fOa/PecClz3oABDL5rwygY3/XE4du/pW
         OPa2WmDwD/ymtR1/vO5NXJxaEPoh2IgrVEv9lIrQrmE6cahFdgpF/SaHX46qJDGKybIv
         GNsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184708; x=1796789508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=BcX9WhsIqeJavfX3TVv+4xP2G1tz9VETufpKDdeZieEeOXVhpABIrOWqjBC7uQsFOF
         kbcW2IaGwoGweGyR8mTv36GvF0QnaZLg2bPZL/CwaPj7kcPmg6+QB9ZW9qzdKAiQpBj8
         7MEyz4DxJ4mdenx1+YP15uIdss8XYcjB7RMcHgy55ZBw81OEoZ+eaJNSf4x2K1pGGIV5
         LDfIxf3y+YBJKwYzAPddm4LMs1rAPzRhmOgWYoRNgo3vLvQRKM0PwYo0Ge9AMUj8GkvZ
         PNuxfi9cV/BM3blMYyXIRtq2b0AxP8l4C3MlLy/tS8xBROJdIpA3ISq+pHIZWrJJ5gzG
         R9+Q==
X-Forwarded-Encrypted: i=1; AL+hErHhfwuygxVtuj/LcwUhiW84I9zI67COoiDsVoH9ylpNqer0HPy5h2zP+lsBleruaom7un0ksL89j5ZT3lI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nslQ5Y1FF05oh9kOqwelitV+OQ3ZXueJ5ECPaCWs8fnS/viRm
	PLkWhTzdCeq+qgc3VniKTs0LBAqMAYzQUIk8VeZUfWyBoLV3Uke3PVeF
X-Gm-Gg: AZFdTZeOgdKmmUdJrhLyctAsqxSYj10F64fPnk41ADBQyJtLHL/eF+6RF/yrwlkY6w0
	9oj4hUDwjAF4oYDm3S9qAmEsnA5vQ5fDMPcGbQCTNUXIbt+wGjdUm32AKbSXthvjsnr4qQK3eo/
	ebhzuVT+G5Ir/zQkFGyLhM3ABGxZmUN4a9fNwS2C/MD1nNpNqtja38iUmouj0waASyOk9xGtOPh
	CvgrV96TuCLfef/aOcmqIA/PVWYoOMokkdOMgFgg89hA9wmkhmU3pTRPsgxGIlN35Bs5S4X4CqV
	lYyn1+/P4z2OLu26RNgbdgLiWG1APLEykdzSJl9H5Jq9+cOabJc/O7A9vFfS/riu1gl+XnzYuuv
	rzFJ5CbQrJFuzMUBoxChuCiMkKFzKcvfRWBqKhFXsqx5qq0T9+as/Yl97OKjKJhTRmOrKzQ6oo+
	gaHfT1vgyuwgezilcURZFIzCIfXhMYp5deiCfiNhZUWYCsHcyxvRzwCQHJ+FGWv8zZdBw9NSnBG
	9zhhgLrnZBI/RAQUE1QY/dDdBQcYnWbqj1InxoEf9+NevokcCb6i0sQqJ++v8PIY5jKGPQ8wsmd
	B9SCJ8+SscciFhAyBgCB28Frc0iGCbX6aG0N/RR+8BwincIJSqk9vyk2YUn2iZYWgBavOG6Lp9B
	RWcU/GBeOI+UrITcDTXB2pApep0+4OZ8SZaE=
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr35229585a91.20.1796184708248;
        Tue, 01 Dec 2026 20:11:48 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm44743103a91.10.2026.12.01.20.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:11:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:11:47 +0000
Message-Id: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
Cc: "Harry Yoo" <harry@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Amery Hung" <ameryhung@gmail.com>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>,
 "Swaraj Gaikwad" <swarajgaikwad1925@gmail.com>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Karl Mehltretter" <kmehltretter@gmail.com>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Vlastimil Babka" <vbabka@kernel.org>
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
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

On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> locks. This is deliberately a conservative RT-only guard rather than an
> attempt to classify tracepoint contexts; non-RT is unchanged.

It's not. Patch 1 adds new failures on !RT.

>  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

No.
Pls do not send stuff straight out of LLM that you don't understand.

pw-bot: cr

