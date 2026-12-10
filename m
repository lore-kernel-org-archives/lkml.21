Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897210;
	b=SSYlp4XSiqKSeWI8/eX/o7KkNa7NqUayTM6dvhgl2fb6goauGPH7EkHrCidVF7E5ffom
	 Mc7rWdKg1gopslSiLe2LiIg+5U7M1AQG0Cns89EHudb9A27fDP8yWe73U13h0HgIFc+vi
	 BAiyFEI3sD818jY7xRR6LeJGxUZNwQcS3XsgV3+EYhdWChU2kp8sj39SRukimrNUaSrnt
	 NVuPwg3Usk3PMe0IOtG9sx4nDNcUbCQHHyrgydCBq3fBZjjIFcXtnH6Rl8cApztEalu/b
	 zViJgGY60U9EAswOshNRSBnpK72qvaPcdbIHnHdQnvXc90dNBOOoxRX8AQZuWN8Zlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897210;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cvHLiV7ucqAqao0o0cIy9LVkn4vxmxTd51ZwxgNLSGo=;
	b=Mo/kEQR2wKNrqa9Zcz8dYfaoZh/G/U7OKrtcmn0O3Vlerv19bjegKyJmwOob3yWPMLLt
	 M4vgYN9dP8jWaRHyLu9MUDZ/qmyefyeCwoBPxU7tApK4R3yWSNKknT9OGh1zY/3i+q0SD
	 5MP5v/QY/FMOphNkTXaZadb5EMdG/Y+qkxuEmXeFcGTXtBgGCfsP0NnyWE86Vhr4mQBXl
	 K4PMeLF7vWtXTU8uCml4KLzUkv/mQeIgG+2bBTgqXalwB8E0wf0lcz7WCS21h3EldzN+u
	 l5E3qFOs62i4IkihvRyRxXPOcYFkGTj7HentfLU0A+9dvv9VpZnEu2M9pxZU6dc9NaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WpE1jhhn;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F38606A693
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F38606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WpE1jhhn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cvHLiV7ucqAqao0o0cIy9LVkn4vxmxTd51ZwxgNLSGo=; b=WpE1jhhnb2BpT8j5uv1gurkDIw
	qppy/6x3PPoM/tnmhtjtGWbO5e+WCMPorQKgmO8oVKmWJFKOQnuvnwBcl8KE01Qs1KlDw1HBhXaXT
	tRTs3MAWQMNB67Lwxkk2RO9iiD7uqWtzN6SxO1IG++bgiqLgpz65V/MkGwUmccgG6BC2tTNfs0q95
	U90M7btpoQXp+hfZuyQwLyUidApzrZ6cygBi/VXbAC4qk8emgjUokys6cV5xXuENwSTdiCiqWCUc3
	QuGic5hWCP3w3woVYI0spVelr6zyNKvr1Z9m/Xn1O4Vdw/e5VhZy1Uef6yAiY0cQVT9Ox8gC/WQsg
	+4E0z1Uw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb2s-000000040Cu-0uTw;
	Thu, 10 Dec 2026 10:06:38 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 1635E300756; Thu, 10 Dec 2026 11:06:37 +0100 (CET)
Date: Thu, 10 Dec 2026 11:06:37 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
	Yu-Ting Tseng <yutingtseng@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Qais Yousef <qyousef@layalina.io>,
	Xuewen Yan <xuewen.yan94@gmail.com>,
	kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 08/14] sched/proxy: Invoke migrate_task_rq() on
 proxy-migration
Message-ID: <20261210100637.GI2668564@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-9-jstultz@google.com>
 <40553a43-a60a-45c0-bc36-68f6df72d33a@amd.com>
 <CANDhNCrWGoHwkhqv7nqD-i04mksJzJFscbV1uaKuh-3=tOd5kg@mail.gmail.com>
 <CANDhNCpRW3YVa3r3ZiBO0wMZ+7ahkYsLNzMhLi-JSp8b34dW-w@mail.gmail.com>
 <26d5ca8a-be9f-490f-a109-5039a1c90dd6@amd.com>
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
In-Reply-To: <26d5ca8a-be9f-490f-a109-5039a1c90dd6@amd.com>

On Thu, Dec 03, 2026 at 08:52:11AM +0530, K Prateek Nayak wrote:
> Hello John,
> 
> On 12/3/2026 3:21 AM, John Stultz wrote:
> >> Hrm. I guess my worry there was the trace event might not be wanted on
> >> proxy migrations, as existing tooling may not understand it,
> >> especially all the sleeping owner activations potentially bouncing
> >> things around.
> 
> I do think it would be nice to trace it honestly to know if the waiters
> are following the owners or not.

You can always probe proxy_set_task_cpu(), or slap a trace_printk() in
there.
