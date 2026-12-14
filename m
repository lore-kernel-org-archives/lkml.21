Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242348;
	b=kUb7AQGuR+yhdOyBHuNmzG2cQVflgxln1NAahxhTlSfCaqveLkjvMMwosEWLRR6ks7k/
	 M9eibySyeibuTggO5uNWUKX8VreBWEm6bvmnMs3Nkr9/7h+n7vu6Lwe2ys3wgKB4rEEaI
	 /fI3SnV7fcs/guXpEoAe5sWlo1utOMZnHEw/A6CCl4yr/6lUJSnkqeeUpUSnC7URLeM7q
	 Qlpk+nTjfiCmxndUbMHfui3G7duWhji3y2JojZWFqwsckKgHUCRxbIdTgIfyYU1AoCUv1
	 IMK/pGjKUxGNQ5lyTImQWNLpvhFUV/nnxBdR+zyal4+aF9lZJqDN+zwrFK60DEmdGXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242348;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bS5JtELIaCVFVTaEsDNipt85uyd+mtZuMjT8ITUOUfw=;
	b=K/Dgw1VGAJVH47v2b4faDRBmEHA6djaZJo106rPQOuoaF+0escxJnU8v9DPi745ptfR1
	 /mX/bNJ1QCKCrAJiTizDTY2Bin4p3sZn8b0qXpXUZj0mM6RYEDOAGnMLz7fGdxVzBz3Ts
	 Fi1DacEfBcah23fBOhQV+MUOXOKE7zorwxtFCGjbdbATSQaYZZIT7vJhNxMOKYRKUMq4b
	 pydgsDHspTApu0PiUbnHH6IQJJ+3GCW0OXVgr/GB0L54kPgHgeoO6h0xocG9bRg3dFEyb
	 SZ8alilJkT6fUJpRjr/S/NMMzeZ8JWwxahEWFmrcp4oYOxSc9sJeYuAKnn1A+CGj3nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYGFzzmO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFE7606A68D;
	Mon, 14 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYGFzzmO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242348;
	b=iG3SlX/c3bOxhXhres9DYm8mCfYi2ob56+6cG6rdgQrcorXday7lh4rZU0zzPvomvzX/
	 yG5CbD/RiqCuun0o/jXTG9T/CmOP1p03pRjmwQhAPupiBPKoWSnM21KhKv/MzKO0209J9
	 rLbG3YM08yPG9/unSpvODlkSeOZ8hXEH7LYOkhhtOEJvASaLuaK4JfL80zQB/+BmZl72N
	 UKojDnk5yxr5qX3qlL09hpMc3XAyATz+ubasLJCBRNuklOnsro50VNkeFCllKdslM8N2R
	 2WFPAQeQ/elESxxkgTGC7G2GoGR0L2IpZeaxeHjJ7noh3zO5wqjuhoyvO9SOY9sAVuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bS5JtELIaCVFVTaEsDNipt85uyd+mtZuMjT8ITUOUfw=;
	b=NiJZvWr1mdDrtWL34rPRe3i5mGiJ2Voq7bSqie2230mLiZmb3WsIVvDEUEXxpGRJ2Ca2
	 BB7Vx4rJarebN+uxjx36YqawS6xJ9py4NrwWv++g3dXIXoIIctcFAuiw+LW8OFNh+tgNz
	 O2NavL9QEXm99/kj/9h/9yDdkbbtBqyJSH3oBvx/TIKTfitiIhdDOkvfTKT1ViDZHWOoj
	 U2DY+2uhjCpbR8Yoqk9iMb8i0Vt8LWUPqGNEkOzxHvBTglJEq9PlIL6JUO0aygjPD0Ytg
	 XR++izwasJhth1hqS9YMHVw55rvDIbV++c0ieojnsBeoAUBPItaXMUxifaepn4oNF9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FB6B1F01570;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242348;
	bh=bS5JtELIaCVFVTaEsDNipt85uyd+mtZuMjT8ITUOUfw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kYGFzzmOB8UEMgN8MiDx+7VWUAplqmAam4lBwzi8kp4IN0ynnq4hYZaAdATA4OseY
	 dPhDpZqRjDTnLyVFi0ig4fZId25nnGKDLpuitLe1o5Z93QU7K8GhhOfaHfZJQlbc9m
	 1U9D96WmVEZzT/VpnJEljrK3iEmFKAYFMifYOpiPrjqEhBd4Cm4NpjH1DhFRZURwQB
	 7WaB8ptdS+/WpJ9vecwjdSS0XZcIDyM5JEU3pxxPe3lRrKma9i7ihUoqfPj/sknISF
	 JhvJJjHFBqdOUlwE5bFidRG62BJ2kruVwKezNP7hChDQw3B4UbF5Q+O346BmmPBEHT
	 Mwo4DwT6BQpyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AAAF53AD9;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:59:00 +0800
Subject: [PATCH 3/6] clocksource/drivers/timer-riscv: Mark the clock event
 device as per-CPU
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-sg2042-stimer-v1-3-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
Cc: Chen Wang <unicorn_wang@outlook.com>, 
 Inochi Amaoto <inochiama@outlook.com>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=1054;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=DRkEc+ZN8zuMQKpphOP4Sx1Km3Qharay1x0eBhLL++s=;
 b=/KWNUd2tCXkOOgNHfZmx68mTJ1OBT5eqYWClflm8BM/+ajq7fDrEk4RbyOEbUpJxm41UPaBfZ
 O+XX2XqOFwxDXgrJeQREiD68dFXawDiCMGYZIiufGZzrb12ScDOiWF5
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The clock event device only programs the timer of its own CPU. Set
CLOCK_EVT_FEAT_PERCPU so that it does not become the broadcast device
when another device replaces it.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/timer-riscv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-riscv.c b/drivers/clocksource/timer-riscv.c
index b310e6721fac774adf45f6e1aee00e490e66fb7a..c1e1b38f67c24f16b731d15b569e4b392e65c9ec 100644
--- a/drivers/clocksource/timer-riscv.c
+++ b/drivers/clocksource/timer-riscv.c
@@ -71,7 +71,7 @@ static int riscv_clock_shutdown(struct clock_event_device *evt)
 static unsigned int riscv_clock_event_irq;
 static DEFINE_PER_CPU(struct clock_event_device, riscv_clock_event) = {
 	.name			= "riscv_timer_clockevent",
-	.features		= CLOCK_EVT_FEAT_ONESHOT,
+	.features		= CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_PERCPU,
 	.rating			= 100,
 	.set_next_event		= riscv_clock_next_event,
 	.set_state_shutdown	= riscv_clock_shutdown,

-- 
2.47.3


