Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223272;
	b=qj8azowvfU4Ag0EGzeoAV29TCBVQyF7cfVs/KLj/w3R0amJG1S6kvQaAcdgtOO0TULCS
	 LhdSta3BCmf3BS4xRFwkkGSiezr9B9s3AB8cNBCnEE7ohOGa2TtSXvQnDHMnKZlKro4So
	 oO6nZVz9/tGQOfhe+Chle7TkOg0PCpFt0FJ+CpDe9iXNPh6RMyMIF8XHMcMB/4EJGPS3X
	 krsOmY7ZBNpcG+A6pEGO5OPHJy8oUxnMRMmgRPAP6uAMMKsQ0p+RLXvsOdShh2FSDy8GK
	 zfceEv7ViwjX7zjjGgDw9rd+8mbQtH3Ar4lXWNrt3BdkXdHf+JU3Z7SaESLbNbxFNiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223272;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TibDWiMP+GjbmjqwmvO9+I+wklVmOIfp+nWTligT5ek=;
	b=bnDYv1A3i0+0j3C0DAK6LnGr/0gSkhTJdMIYJTUtVUJyteQMiUEx1XSLuX+uwLsWTyh+
	 MqvkKMAOfJTB1DxvW5uMTP6LaVnafng/3VMNIn7x2R2LRLRWuE0z0pXJj6yy0lO6dZR2O
	 1VU2LkBa20A7Mi3h9/+3xTOC2m5g0cjedW9BZnj7oYS/w0m+5v6jNeo/rSIk3xFUGEOU+
	 ggBe4TrOcKRZ0PDKF7qE1mkPZ8KXLXom3lkpELKEpoeOkfGp5B9t718tD7WrZjbtHp7XL
	 Glc7K5CeFmPafUG//acf91MqdjPhxFenvcSHDT8BS2mterzKGJjprrnKvxan2POWtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=K8nsWZXj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CF9606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=K8nsWZXj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=TibDWiMP+GjbmjqwmvO9+I+wklVmOIfp+nWTligT5ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=K8nsWZXj7C2aNqvz/4+skaDA9FmLEurTXf4JTIoVhlmJz4RO3ryjtOvnGKDccg88P
	 9pQqIOZOe6zP+TeTsdOm1pyepX3UF6Vm/cJoaHeimu2dnKeel/4rDrgB6/p8s/HSp3
	 zCdaqiYhM42Jl6TF6DZorxxlnNKQoM4VxpESKB9cjrUgrJP6ngki12eMxqolKyz15y
	 +9o5wL6/Dm/RPH2wtIJHkHJXF2dXV30XGSK7A0rMqjApZtugjjZNF9Uv2d+SAW9VtX
	 YPSw7+pM6lxpuoCIUCfy5+Lz3MyhezKf7IUWRQhJp2wfuGydeWdjIUvYYxorpP5ryh
	 4GA2Rw8WxJ1hA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB2z5gzYhT;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 20/36] sched/deadline: Keep a task in the root domain that counts its bandwidth
Date: Wed,  2 Dec 2026 09:54:21 -0500
Message-ID: <20261202145428.341797-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244007@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <ed252d9e5a0378c5b212bef2da7b6892ca5fd92b.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244007@kernel.org>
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

> Should the dl_departed_list loop in dl_clear_root_domains() also call
> dl_record_bw_cpu(dl_se, cpu) when it re-counts a departed task's bandwidth?

Yes. In v14, dl_clear_root_domains() will call dl_record_bw_cpu()
when it counts a departed task again. That records dl_bw_def too.

Thanks,

Mathieu
