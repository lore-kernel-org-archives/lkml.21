Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191511;
	b=A+U5nMHlaVgU4+i4lEut6ZHuKoG6gLwvFgI8WQhiEHmO35mU8hFyUbNUPbxidQlsptJg
	 NvWqYhepP6EFAGXgzPTFk6a2at2KZedYcgRWCZYc8XYUxCCyVMt5lZCnLH50NgTyQf36V
	 fjzdFbKpGtezBZN9wx9/A8ywdNyArzQqGMRKvb643r//cge05zAJv8CHaH4iNRWSyrd23
	 0zizanJFNHvQyTi6cko72nJcLsxxXtpm1HFwB+PEPPJTd1VuD1xrx9mhF49PxG4Pp2VxW
	 MGZwfD7HR8+zc6fkOZoohrwKfc2+3Dr3en2ub9Lq05m8lEbq/osxWNB9DWYJsMXDJzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191511;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oFPRkBVBkN+x85jVqk78usogb2JuIirs6LnQMVcTPBg=;
	b=Fv2QZKsDWv83maiQRCU7kdwUfEeb/2oIuV68+P0h7wq3HgS86PeVP0xElToFn/vX7Q1c
	 kmOJcEFB0qghnaDgXuXKB3sB9M61DH4hm1ybiw7H9Tg7YuZw/6ONJbm5iGjlngq/dQCoc
	 tHc2QEL4uDzHVDoPmO62Or/8yO5393dX5lNMDwdV8JW17UlkgffTDpiWfDsTskmTIJyY/
	 EZWs6l+ZuAllIEC8SUUaooSqOjz4Df5I6FQJuGRGCzbgU823KK9+I39t0R9R3kplyL2q5
	 X+15SjltDpH6xXSblLT51ONxycURNf4QsDn4lkNJtOr3SEoGwhbF4NSnIAoUYpuEEOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b="i8kb4Xm/";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DD63606A31A;
	Fri, 25 Dec 2026 09:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=i8kb4Xm/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=oFPRkBVBkN
	+x85jVqk78usogb2JuIirs6LnQMVcTPBg=; b=i8kb4Xm/7iNA7uRDm2Ji4DJq4n
	H8LRxEwonIOc9SxeOasxXoLGQL309AJHWnxceYASvQJV658Ii/B+9bpte+cZvjSo
	6B5Flq9Wk+3o4YkyRF8kQlSUwfX3vKDQ+W19P4xVXkljAaFDlNXzoyjd8Umqu+j1
	Oap8VB+Wpt++waE3o=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app2 (Coremail) with SMTP id TQJkCgA38RqEOS5rRCMGAA--.21075S2;
	Fri, 25 Dec 2026 17:38:14 +0800 (CST)
From: dongxuyang@eswincomputing.com
To: "Daniel Lezcano" <daniel.lezcano@kernel.org>,
	"Thomas Gleixner" <tglx@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Philipp Zabel" <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: ningyu@eswincomputing.com,
	linmin@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	dongxuyang@eswincomputing.com
Subject: [PATCH v1 0/2] Handle all resets of the DesignWare APB timer
Date: Fri, 25 Dec 2026 17:38:08 +0800
Message-ID: <20261225093808.192-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:TQJkCgA38RqEOS5rRCMGAA--.21075S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4DZry7JF48tFyxZr4fKrg_yoW8Ww1Dpa
	13WF4jyrn7WF4UArsY9F4Uury5Za1rtFW5CF97KwsxAFy3Jry7Xr109ryYqFW7CrZ3urya
	ya1Sgw4rAFyUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBv14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lw4CEc2x0rVAKj4xxMxkF7I0En4kS14v26r1q6r43MxkIecxEwVCm-wCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUmjgxUUUUU=
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

This is the second of two series for the DesignWare APB
timer. The first one updates the PWM driver for this IP,
including OF/platform support, and is sent separately.
The two series don't depend on each other and can be merged
independently.

The IP has two active-low reset inputs: timer_N_resetn resets
the counter/timer logic in the timer_N_clk domain and presetn
resets the register interface logic in the pclk (bus) domain.
The snps,dw-apb-timer binding only described a single reset
line and dw_apb_timer_of only fetched the first reset entry.
Extend the binding to up to two reset lines and make the
driver fetch, assert and deassert all reset lines. The timer
reset is kept as the first (index 0) entry, so a resets
property with a single entry keeps its old meaning, and
minItems remains 1 so existing device trees stay valid.

Updates:
  Changes in v1:
  - The two patches were previously sent as 4/5 and 5/5 of the v14 PWM
    series [1]. They are sent as a separate series now, as there is no
    dependency on the PWM series. The patch contents are unchanged,
    only the subject of the second patch was adapted to the
    "clocksource/drivers/<file>:" convention of the directory.

[1] https://lore.kernel.org/all/20260730111425.1680-1-dongxuyang@eswincomputing.com/

Xuyang Dong (2):
  dt-bindings: timer: dwc: Update resets property items
  clocksource/drivers/dw_apb_timer_of: Use reset array API for all
    resets

 .../devicetree/bindings/timer/snps,dw-apb-timer.yaml     | 5 ++++-
 drivers/clocksource/dw_apb_timer_of.c                    | 9 +++++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

-- 
2.34.1

