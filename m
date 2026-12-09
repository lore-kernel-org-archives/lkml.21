Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802729;
	b=UHH/qJX8tWDG1XMQ5+64ROWghoKwrD45Mt7jFNifT6tqtP0vwqd7YOb8Q9JnAW/+tKvd
	 xEm6enzlG04Q5lxl+tL5hDAwrATKXKCfZJ27tAaVet4ZMHLF4P0r8/XlsUn1j+NtxtSgH
	 vgl65wA36DmbHUAjM9R1qMB4iYam98mulKgkG9RVMZYDzcLlqxl/HDGWsXXdwrnf3YllT
	 xHMS74R3aT4gcW+gdFdjyiTbz+2nHh5jXdnTzmIUWzFACCEcWUiVnDJ/kJ0mEUwEZid/A
	 beaurdOcfcQTHq8fjlowmfXaoJdGHrdWWa7t/Ktp1bArnBVwGd+0m+ayg5l9QAIozow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802729;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=geZG1+b5lMUFSHtrH/viw6u4a9HGIeXKL8Ez2+vb+p8=;
	b=YedI7XGQ6amq3HspXOj5YNf/ymY3bMvOL7ZYWUouKjRTq+dBnh2IJpmTewS47gX3VYnt
	 THJF2s8edOtiPjWRH1N43B+O5KSL7NL3zV2cslMsEEIOh5SnEfDv5U7DknV/TR0WamUES
	 A1BYxAwR6y5qId5w9vqG6zn1LtoTe5EB36RgzmHO3visAliLtJXkOID1zGelCpFAl3cOP
	 B6HsofWVEN5uN/+fZWE3IZW5NfRNefq2e+89x0bPrtGRYfIvzW9PcMZR3k2b7njlcJWSt
	 SQSjk4o0aa4DED6thN94MVx0jUO5+4azNMPl5KPFErt+sDlmK55hbas9Tx9l6QQ2v0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afmn2XuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADCF606A336;
	Wed,  9 Dec 2026 07:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afmn2XuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E367F1F00A07;
	Wed,  9 Dec 2026 07:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802728;
	bh=geZG1+b5lMUFSHtrH/viw6u4a9HGIeXKL8Ez2+vb+p8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=afmn2XuHjn7EK2Hz6gAmmG1S3ylDVaS8vRKNwZf/+dyN9HkfClPdtjmYmWXdCDsLE
	 fNYgVtBVIZajDCqF5iPOjgz0QRWAJoimhShiF939cw3K6DJJHCeKG9y/RK1guEnag0
	 zangi5B7jRkaChQJVBmFnKiRM7u1tZfvOCxBygtYDQqrpViL4j/kawEyJGACrHWcxz
	 vR6w9piXlfFGz//eF9gCyyvRMiF/khfvzOsv9Bc70edx677cfaAEev1LolbIVsg9kI
	 cZw46BzPMgIevQhIWpL2Awcqsxia5dIQlhMOjB62TmE7BtqNvXJ6KQBKUuTi2z454l
	 Ra9tW4dFvJzGQ==
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: netdev-bot+sashiko@kernel.org
To: 163wangjack@gmail.com
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, xiyou.wangcong@gmail.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com, mhm.dawod@gmail.com,
 esalomatkina@ispras.ru, andriy.shevchenko@linux.intel.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 07:52:07 +0000
Message-ID: <179680272744.3148.2154441905839498837@kernel.org>
In-Reply-To: <20261205073304.86227-3-163wangjack@gmail.com>
References: <20261205073304.86227-3-163wangjack@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes tag and the commit message blame the wrong commit
  and describe a race that does not exist.

--

net/sched: cbs: use atomic64_t for idleslope and sendslope

This patch changes q->idleslope and q->sendslope in sch_cbs from s64 to
atomic64_t, the same type as q->port_rate. The goal is to stop 32-bit
kernels from reading half-updated values while cbs_change() is writing
these fields.

> q->idleslope and q->sendslope are s64 written locklessly in
> cbs_change() and read concurrently in cbs_dequeue_soft() and cbs_dump().

[Severity: Medium]
Is cbs_dump() really a concurrent reader here?

In net/sched/sch_api.c, psched_rtnl_msg_handlers registers RTM_GETQDISC
without RTNL_FLAG_DUMP_UNLOCKED:

	{.msgtype = RTM_GETQDISC, .doit = tc_get_qdisc,
	 .dumpit = tc_dump_qdisc},

So rtnl_dumpit() takes rtnl_lock() around the dump, and every
tc_fill_qdisc()->q->ops->dump() call runs under RTNL.

cbs_change() also runs under RTNL:

tc_modify_qdisc()->qdisc_change()->sch->ops->change()

That means the dump and the change are serialized.

The reader that does race with cbs_change() is cbs_dequeue_soft(). It runs
under the qdisc root lock, and cbs_change() is called without
sch_tree_lock().

Could the message name cbs_dequeue_soft() as the concurrent reader? It
could then either drop the cbs_dump() claim or describe that part as
future-proofing for lockless dumps.

> Fixes: 8eb54a421a62 ("net_sched: sch_cbs: implement lockless cbs_dump()")

Is this the right commit for the Fixes tag?

8eb54a421a62 only changed plain stores and loads of q->idleslope and
q->sendslope to WRITE_ONCE() and READ_ONCE(). Those accesses were already
lockless before that commit, so it did not introduce the tearing.

The race between cbs_change() and cbs_dequeue_soft() goes back to the
commit that added the qdisc. In 585d763af09c, cbs_change() did plain s64
stores with no lock:

	q->idleslope = qopt->idleslope * BYTES_PER_KBIT;
	q->sendslope = qopt->sendslope * BYTES_PER_KBIT;

cbs_dequeue_soft() read q->idleslope and q->sendslope holding only the
root lock.

With the current tag, stable tooling would only backport this to kernels
that contain 8eb54a421a62 (v6.10 and later). The 6.6, 6.1 and 5.15 LTS
kernels have the same 32-bit tearing in cbs_dequeue_soft() but would not
get the fix.

Should the tag be the following instead?

Fixes: 585d763af09c ("net/sched: Introduce Credit Based Shaper (CBS) qdisc")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205073304.86227-1-163wangjack%40gmail.com
