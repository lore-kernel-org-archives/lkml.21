Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970350;
	b=NCIs++UhLwZbfLzRcYBxDTJ+gqQ+4/pd00r/Xa7zgdgH/GQwRlBxti4dKSDNWz3k30AR
	 /3B76t7RH11Ii6OwNKGi0JJxA/6XiIidcDWfVqtm3RcXO1ErReO6vqhGp9573K85bFHwv
	 dYH/nhL6xOPTsHhSQA4IIF46iwE9DXLcKJhJKMcq/WzAzfyJDYjsB81NMoD6SuGaQ7p50
	 5idkF6KjszhrZ2udWENKU+pccQ1BugR49PiKTByXmHKO/YtJnfXLMuPZmtItRPVzs3pLN
	 QVZmBfUsJ2uZoOxhVw+s6fs280Gy0AXrR5vxZvHjuFVARTZcf64wd2mvS0BDwDqL6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970350;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Date:References:X-Lms-Return-Path:
	 Subject:Mime-Version:Content-Type:X-Original-From:Message-Id:
	 In-Reply-To:User-Agent:From:Content-Transfer-Encoding;
	bh=jmAYt2ezmNZLVbMgrHee/hiuM0De6kGqM2+OBXGV5lI=;
	b=UOfJGnslboIWoMmiT/Ob40Vo9CU1Ixi/hXH1hy68eFuxFtexx/ppPT5oD93Fh93TfVj8
	 Q8roMHZ9DKCQ6HqqtqlOKFpMqDX9jBj+NXenrYzW4EMcRR5EakgxTjrf7DoqBzNRh/pFv
	 kXVxp5SdOz4vUnQ6ST+qZfAnukXAxegrA5oT70A6nLYLNhcHOuG3xGoCvlT5sIiLM8+Ix
	 aMfaW7/yJ+Utv7bbkOgqvZ0FtsIIRB9Vbg8HAdrDA8fp1KsnFQH3myFGpBf9xaleoflKA
	 OUc8qO6PVQAAwhRs20wQQXO15y33TchWsZHYo9eZM+UkiEE+azda72mA3SPIyY7Znpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dJpatjp2;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F00606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F00606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dJpatjp2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796970339; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jmAYt2ezmNZLVbMgrHee/hiuM0De6kGqM2+OBXGV5lI=;
 b=dJpatjp2BuYoCE7jkc2CossYwLOt4odTR0z3YhxWZ/kyEL9T6hBGhpsMD2DLkzrOL5iaMg
 KLaITvjDWAQHodr9/q+FlgYTsWaUvqTAEwiWJHXCUkAVlw+hSmr0YLv3MenZALSVGZuVOc
 DkuLQAAAaoell6vsqYOlfb72nT0No70uOBFFNDW1z33cJ0sMmxTrvqt66+DZVR3XMLAdwd
 IOdgqME9wfJWdnPjfmsdTlHgrTnLkALB6qaopOML+MhMPS+iQGyhpiZc/0O0WEatvSKSu7
 7LZf8pMNZpBfB/XY93amObI7LvvMi8omf2yFr8zF05HyxnDzUO0X7aHrflt+tQ==
To: <paulmck@kernel.org>
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Frederic Weisbecker" <frederic@kernel.org>, 
	"Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, 
	"Joel Fernandes" <joelagnelf@nvidia.com>, 
	"Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, 
	"Uladzislau Rezki" <urezki@gmail.com>, 
	"Steven Rostedt" <rostedt@goodmis.org>, 
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, 
	"Lai Jiangshan" <jiangshanlai@gmail.com>, 
	"Zqiang" <qiang.zhang@linux.dev>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	"Petr Pavlu" <petr.pavlu@suse.com>, <linux-kernel@vger.kernel.org>, 
	<rcu@vger.kernel.org>
Date: Fri, 11 Dec 2026 14:25:10 +0800
References: <20261210045103.26247-1-zhaogongyi@bytedance.com> <e953779b-3515-4350-96fd-74ab8e82421f@paulmck-laptop>
X-Lms-Return-Path: <lba+26b1b9760+ec3ea8+vger.kernel.org+zhaogongyi@bytedance.com>
Subject: Re: [PATCH v2] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Message-Id: <f35a9c05-b321-40cd-b58c-0521ad4a6609@bytedance.com>
In-Reply-To: <e953779b-3515-4350-96fd-74ab8e82421f@paulmck-laptop>
User-Agent: Mozilla Thunderbird
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit

Hi Paul,

Thanks for the review. Yes, for this ORC scope, if RCU is watching on 
entry, it remains watching until the guard is released. In v3, I moved 
the entry check to unwind_next_frame() and used static inline notrace 
for both helpers.

Thanks,
Gongyi
