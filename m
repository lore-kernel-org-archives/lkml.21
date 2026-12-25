Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191551;
	b=3TuERoCD06RU87LnAENuBPUZ1HetHdX0gzYKysyQJPclep27MdCvuoKhxNSspmT8itkU
	 XDOtCPtR5BXQtK0S0askUiQ56ASa9L91BdxMG6R9etrKR+pK/95/0EsmaLGRQUB91gZre
	 lHJSY+9n8PKwFZ+jGjWmKpzqJatGrHRCW17o3RGpytMTlysqCrd7+5jFAGehXZVtojyer
	 S8tQyQg/C+xlCaHi/tZYUepVc4pVJSe691QgxiLLO7Bbzgl+ozW3fz8C3wr3jRBmMYiBN
	 XhH4F6QetQ5Wc+gCXhSOeCyKTLh3iOQiO+njoGvRYFQ7llCmq88mQOhCA6IE3TT+wTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191551;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dKR3xy0scFr5zAMbqh3CDZagyvml7kvx5rrw6uEy0b8=;
	b=Cka+KR5btLMMZEFwZauv344Z0NyWL3zxvCOVOGSKkjJBV/lcAH+hzOpM2bjlDuDTXdtW
	 HHlkf8HkrTgNskPyQYiiOBvze6TuNKKSB9YSGdjMN9wWOLLF9947SDMUBIcJdcw5rsFyL
	 LvOOh3yr2GQkqqLzdcKRQdBB1dVg9Q34m7yOU9M9zXxjKIGZBTHlhoqfM0+2Pu8EMHnir
	 fHrteTCl2RICf7+ODEguvCHBzjZP2Myp/+XhX8oHewufIMHRs4TkUA3TBuUYzZne7lHVV
	 9r4YBu4KEgGl7oBtrgrDbERuRiXHLGJEK2HBCmrlJ1k2XcJ3yjY23bo2nUa5yxJmvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=blAtZH+T;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B700606A31A;
	Fri, 25 Dec 2026 09:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B700606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=blAtZH+T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=dKR3xy0scFr5zAMbqh3CDZagyvml7kvx5r
	rw6uEy0b8=; b=blAtZH+TfJyMoWPvXF37tzka7e++iCcHbQ3U+nuB6UCzwQCiTW
	Gzl+8trjTeOmeNQMU+qZ/8oTaWEBolo+zSUqfXJTyn1WezFz00UvNKDqXWhKNIWa
	RN9ZLI4j78hs3rqIjkUpjhu4rEerngCZUQwfYlAO4RUh8e8/21vdbUr4I=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app1 (Coremail) with SMTP id TAJkCgC3mOKzOS5rhSQGAA--.16620S2;
	Fri, 25 Dec 2026 17:39:00 +0800 (CST)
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
Subject: [PATCH v1 2/2] clocksource/drivers/dw_apb_timer_of: Use reset array API for all resets
Date: Fri, 25 Dec 2026 17:38:55 +0800
Message-ID: <20261225093855.229-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
In-Reply-To: <20261225093808.192-1-dongxuyang@eswincomputing.com>
References: <20261225093808.192-1-dongxuyang@eswincomputing.com>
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
X-CM-TRANSID:TAJkCgC3mOKzOS5rhSQGAA--.16620S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4fuw4xGFWrAFyDWFy5XFb_yoW8uF1kpF
	4fGry3Jryv9F4F9wsYyFyUuryfuF4rtFWDGr4Skw4kA3y3JFy8JFW2kry5AFW7ArW0vrya
	vF4S9w4rua4UAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBv14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lw4CEc2x0rVAKj4xxMxkF7I0En4kS14v26r1q6r43MxkIecxEwVCm-wCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUHCJQUUUUU=
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

timer_get_base_and_rate() only fetched a single, index-0 reset control
via of_reset_control_get(np, NULL), which does not consult reset-names
and always resolves to the first entry. With the binding now allowing a
second entry (APB interface reset), a device tree that lists both lines
would leave the second entry permanently unasserted, since the driver
never touches it.

Replace it with of_reset_control_array_get_optional_exclusive() to
fetch and trigger all reset lines listed in the device tree at once,
ensuring every line is properly asserted and deasserted rather than
only the first. The exclusive references are intentionally retained
for the lifetime of the timer -- the hardware continues to operate
after initialization, and holding the references keeps the resets
deasserted, preventing other devices on the bus from re-asserting
them while the timer is running.

Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 drivers/clocksource/dw_apb_timer_of.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/dw_apb_timer_of.c b/drivers/clocksource/dw_apb_timer_of.c
index 3245eb0c602d2..3788b46e49ed3 100644
--- a/drivers/clocksource/dw_apb_timer_of.c
+++ b/drivers/clocksource/dw_apb_timer_of.c
@@ -29,9 +29,14 @@ static int __init timer_get_base_and_rate(struct device_node *np,
 
 	/*
 	 * Reset the timer if the reset control is available, wiping
-	 * out the state the firmware may have left it
+	 * out the state the firmware may have left it.
+	 * Use the array variant to fetch and trigger all reset lines
+	 * (e.g., timer and APB interface resets) together, without
+	 * ordering requirements.
+	 * The exclusive references are intentionally held to keep the
+	 * resets deasserted while the timer is running.
 	 */
-	rstc = of_reset_control_get(np, NULL);
+	rstc = of_reset_control_array_get_optional_exclusive(np);
 	if (!IS_ERR(rstc)) {
 		reset_control_assert(rstc);
 		reset_control_deassert(rstc);
-- 
2.34.1

