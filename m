Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906791;
	b=KXKJhFcKtSDnb6y5po/Qc/Yr//KsKHufwUuyJKCsaJMN9yJ6C+CAeecqwUKFfBYtQWgc
	 QwJSHsTB5/KgH9zvfQ7zyf9YjNZ8VdZnRvtWfCJkP/6edTjzMbo4StaXEul+SDNaSBDJn
	 rWAxOUS1X5MO+6VRc2yIXrNnApsF79YwyJ9GOfPKp/9P3uLEy/hN/BtkcB/BJbIN3HT0c
	 H5VxhXvdQxLo2wNJVh1glsaHrGCgY+lIFjeC4mTU2jAXISafPSgctiwSAIZWp8SfpTgMe
	 rdjSQw1BxKDj0HdN33TyAMohet8M9cySTMtTuqupJmPtt/oCjCwj8EaZcPjcfS+DsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906791;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=HYZXmGLGMG40bLYHAFCFC8MsTD4SLkquydQmLsaw5yw=;
	b=eTiUqV8yaTYS9KxqlCo2ODoALvHBUPf/bKKtIebxw673PiqKYVpKVwTtFCJKngQCD1Jg
	 94Ne1r1HpbasfBRD8JGUo4xSHWApqVe2I2v3fiLyImVhGITAHwVf4U3lumcJJHDysRCV3
	 7oh7Kce6/V9YzRvczQ5rSjPqvrSf/L6obTgc8mv7ENaEjfhaKjWyjaKIO4vleAWkO1ZWv
	 tpxWtJhO7nud6/qPzBwGdLTKznMOBaBfBCpxOSt6AvgrfTGmlK/2JQQi8mj0ReUdk0M8y
	 md9X/F0J5fV+LR1DObJ9O4noR/xQbMbFXRyhIHAH5eql7nYc4ecV2t6aa/tY+aHZOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eKkWL6ZV;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549C1606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eKkWL6ZV
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a8884;
	Thu, 10 Dec 2026 20:46:26 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: cw00.choi@samsung.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] extcon: max14577: Fix potential use-after-free on removal
Date: Thu, 10 Dec 2026 20:46:25 +0800
Message-ID: <20261210124625.151928-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <dd97fe24-aa23-47d7-9940-3dab1c52e597@kernel.org>
References: <20261126-a35bb25eb5-u60-0@mail.sdu.edu.cn> <dd97fe24-aa23-47d7-9940-3dab1c52e597@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffd9d2d03a1kunm183d848b934b4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1MVk5JSkJJHhkfHUhLQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=eKkWL6ZVdJdZrGlS8i7FilaEuNA0oKFjhvV9EHu6qd3bkrNLHfMBFHIYm2PlNdRML8w7cLw2KjDr4WvFdjqQpjLL94xWLb11Esmwi12/u/u/a6a3mXgL/GC0A2zbHa/2jyFXeRuq9mqKWQQpdaxbjNZWAShDQfMVTfXHTMzSiaI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=HYZXmGLGMG40bLYHAFCFC8MsTD4SLkquydQmLsaw5yw=;
	h=date:mime-version:subject:message-id:from;

Hi Krzysztof,

Thanks for pointing that out. The line in the commit message doesn't
explain what the tool actually did. I'll make that distinction clear
when describing how the issue was found.

Thanks,
Guangshuo
