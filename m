Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056771;
	b=g5Cd54qEev3n++UabLWbi7nYLohaQJ60urI3cSRZrmbqSiyvhIvC/zoKz2l4RtcdJEMR
	 zrZtSh95i4in1eQPYtNP6ScNGvPjoJ4SwQqae2M17/NY2z2ji6FexCll+pEoiqQwseHRC
	 lZlHqlo2mTWwnsL+R1oemOxjtdb68A3HbvYjSxJZZB1+eX+g6g73Vv2yl/nCdDQ8/Xsus
	 Rsapc+Ay+NRSt4Ubje+Gacg4LoCVx3Cv8JaeXYNB3PN3B5g7mWWzC4JYfRCVDuciaWm78
	 M467taQlHcEHbIjYWyA6xq9noZO8KVb/C8d0C3i4O4CSSn73jiQ1WDx7TRU3trJNt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056771;
	h=DMARC-Filter:DKIM-Signature:X-SMAIL-HELO:Received:X-Sender:X-Auth-ID:
	 X-SMAIL-MID:X-SMAIL-UIID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AO6Id+IhLfAEN8M2NVumDL5MsSevFwPLaBZAm85bzLI=;
	b=x5/HzQ4xK682nQu/jueFb6VM02G+VmzubnQDJflZXcW7tlMzp4ESCSQsGu6CNpj/6UkB
	 zusSQyhBM4GiHMiDttkQ+qGMzgmpQpWvxzM0sPVHX9CJUcoZP+uvfuULbOtEdCnIhCTk4
	 fpNP6SYueqgR7CsRNgWDgLsTbq0e86ItqJyBy1zQyS4DVd6ptvGMSNXwNJZwCFZ4XMUcw
	 l7oNRILgRxUqtneLeTNPvWU9D3ed810RmI08mQ/Uzd5jKKLMufD6Gz7+lMvrWq+m/je4u
	 oFBa5CXacbW5msMfEPsPajsp68X/OgUHuDi0xvb9RqUafgKEr5xlwJiKJUk28otrzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sina.com;
	spf=pass smtp.mailfrom=sina.com;
	dkim=pass header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=H7o1nAaJ;
	arc=none smtp.remote-ip=202.108.3.166
Received: from mail3-166.sinamail.sina.com.cn (mail3-166.sinamail.sina.com.cn [202.108.3.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F3A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sina.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sina.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=H7o1nAaJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sina.com; s=201208; t=1797056769;
	bh=AO6Id+IhLfAEN8M2NVumDL5MsSevFwPLaBZAm85bzLI=;
	h=From:Subject:Date:Message-ID;
	b=H7o1nAaJmTuQ6BQktNx6MP0ZbrS4qxrT9f5YWbC7kncbvjgZbkqk0ig11FRJW+iG8
	 Pcp6grDJhfoI3Nf/WpboC1LSebhtCJhFy9ywMS9r5DC7FF+l9sNkxgVgLhOXUsKCRo
	 /CtFnDUrEzH0kG7aF3KkvqnFwqv2xGvmzpSDqqrc=
X-SMAIL-HELO: localhost.localdomain
Received: from unknown (HELO localhost.localdomain)([221.216.116.62])
	by sina.com (10.54.253.31) with ESMTP
	id 6B1CE8F400004D44; Sat, 12 Dec 2026 14:25:59 +0800 (CST)
X-Sender: hdanton@sina.com
X-Auth-ID: hdanton@sina.com
Authentication-Results: sina.com;
	 spf=none smtp.mailfrom=hdanton@sina.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=hdanton@sina.com
X-SMAIL-MID: 1991156815935
X-SMAIL-UIID: DDB0341840C4428785DD2915E3F088DE-20261212-142559-1
From: Hillf Danton <hdanton@sina.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
Date: Sat, 12 Dec 2026 14:25:44 +0800
Message-ID: <20261212062546.591-1-hdanton@sina.com>
In-Reply-To: <20261211141119.1442608-8-vincent.guittot@linaro.org>
References: 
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

On Fri, 11 Dec 2026 15:11:05 +0100 Vincent Guittot wrote:
> Add a new level for selecting CPU when select_task_rq_fair() fails to find
> an idle CPU. This last level compares the min slice to select a CPU where
> the task could run 1st.
> This helps a waking task to select a CPU where a longer slice runs
> instead of one where a task with the same or shorter slice already runs.
>
What is missing is -- why is a CPU with longer slice is preferred.
I failed to find the answer in the rest of the pacthset.
