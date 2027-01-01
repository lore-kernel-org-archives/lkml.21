Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800755;
	b=KUZyNkQm8BUxL9VfbFmSpbwG4BvkC+DlDH4hY3X22V6xIyuLqEpA88y/fCnrrZWo57HJ
	 hkOWkq+39gwxXTKORpFdmtTb3BAMsc+EEhXL4CANg+GB2TGlHXAvHKmMcZI0bUgW92iKV
	 5X291uFYtvAbP7WYuQECer69ETvaDmYlWym5MkZSpdQDo0AuTonPZyAY2z5nCLnVo9Y+L
	 15NR3Wsez6e2hK6gDv4uYktTdF0vAy0nEQ6vf+rxkcpGOW9VqvZsCUPW32oAlnhUenlbK
	 BY4+AmjFs2Fv6X8Dx4xL4/nk5UzQLwvh3HnhG4zY3Ah4P1QcGxqLxvX9q9RIRbpgsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800755;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQiBLPxiQO6Cbk4eE7ind2ZI4xZca6N3QEa8nQG5ias=;
	b=KhlL9dwPk2HgdH/AzRoXDXKSOG89R3qeeHJStaMDxOiD10YHMO+RjFyifgQjC3GLbURN
	 1aCIjVqsXM6SHm9ZdOk/4RK17ly2zfglbJJFDiroRbAFlI89Jt5foWG+UKtHfW7EFTqEz
	 3fOBk7hy4C7u6VxqEb5lc9nKYSpJqHYu47IyZzLAhmi5sXHtCaCk+Krd3HNdoqyvJEJvx
	 er7vJil1xqMwed2euK86kybyc5icIifOhUCK0xN70xzB3KBQPSXSO6b5Nyp6V4B0C+kfE
	 EjKGZ4QxscR0Jw37AKf4roP/nXSaD9wlFLnfBTfRqkGnB0CM0PSoaZgUjl1UVTj42DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EXgOUFOi;
	arc=none smtp.remote-ip=95.215.58.98
Received: from out-98.mta1.migadu.com (out-98.mta1.migadu.com [95.215.58.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9637E606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9637E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EXgOUFOi
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pQiBLPxiQO6Cbk4eE7ind2ZI4xZca6N3QEa8nQG5ias=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798800752; v=1; x=1799405552;
 b=EXgOUFOiRMRDItrwyMMNI0idAKStowtz5orek2QetjGyQB9ZeX7P98NN1jnJQkoY9R2f2H91
 aMVWxnpzPj3pxrVTOZdc3hRwscfNxw0ezM78qnanZO+KrEEj0gI/V2CtRp5r6FgFx+Xu6Ch0vhr
 bnm8W40KpenIqtQpSV3BOCBM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 121007e03d8cd060;
	Fri, 01 Jan 2027 10:52:32 +0000
X-Mizu-Trace-ID: 121007e03d8cd060
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:52:12 +0000
Message-ID: <20270101105212.3401-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
References: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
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

Hi,

As suggested by Sahiko, I have sent v2 of the patch with the "Fixes:" trailer added.

Reference: https://lore.kernel.org/lkml/20270101104314.3157-1-sreeraj.kurup@linux.dev/

Best regards,
Sreeraj
