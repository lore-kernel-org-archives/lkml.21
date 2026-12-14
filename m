Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262673;
	b=iMNAFJNlhSi7FSbL3ZX9fMSDHuvr/0/qvrNCxz1uCs/UrEF1e7R3OCCm84SlmBVVFThO
	 yCjHo1pp8GB9o9aogt693Pj6PteCKGKyLbJuT03ao4qGW2HwasjdinW5BiTOQ8Ewbp+3c
	 buZ/jD5dV5cfvO4Da2Vrme+ED+kcFhAw5sYQsBBKSr17jpV5qkfuN1n8trfXKOI4SQ3va
	 448Ld5Ih0TQWrxbGf9ha3jhuU6Nt5niCJMEa5Q21oJVlyxJ9ifuDpCzH+e6HayGuWt8ah
	 cM6w/fX7bOwDXWDkP52RzM84Nnxj7UOV5WeoaLEX7aOr9TCluRHJfKcDwObZOVBk4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262673;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kPVxE5KvQhtVoxqaWTSP4DTSsZgFWd2jvWkhL6cDVyY=;
	b=Qix3gXXARD9CI35Rqtk1XGmlTdBG39MMYEBKQFBzr/wpVuNYSHsEepW5dVBX7PyCwUj4
	 L8yd0g45xFBnK0ILT4k3Ldl3UMig5bazt/ImgCid3BcFGjfiRQtZqDsFGmhj0llXGbDUw
	 C/T7lyss427PebSlSon5G4VNsBWPZ/AHhPO/w3begEK4ObtuTCYH+tEBlNc4J4m5hEQBM
	 9FnyvsbX3pCSySjhA0scx6a6ZW//QOITQlS8J390jn5omtE8RB9sLAcudL2pxuqKmVvgl
	 KnH/yRGLW4Z8steX/hyQwKul59nEY4knEg1d9prJzMLzqryHGUlP8tHzFWF9/yFlYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7RAX4OY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41C2606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7RAX4OY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F4E1F00936;
	Mon, 14 Dec 2026 15:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262672;
	bh=kPVxE5KvQhtVoxqaWTSP4DTSsZgFWd2jvWkhL6cDVyY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=V7RAX4OY7EZG7szVs6hWwZaKNO5U6LDPAAhvEoAIojjHIZH1wCQyMfxRQwTjheNlJ
	 E65aBO5f7xKXmH3KbrPfIOm4GOn/w34E+V254jSx/6DXwz3d5KzCvtlH7CQUEvAY8x
	 UruhVGDQExY7Wr41pW96CVo9tly4tixIdTxe11R2ZITN9EMDdJwb6A02WDjHr0RPeI
	 YEcAjD0O6tkfef8hka3Z8JvUycQvA9K5WVzh/FhJBKctJj7XwQIaE5VEroUk4jU97k
	 xIQe+h5r7Li5ablOpG+d1/tTE6JqMGI7PFCI/EbQiuB9/eW/HWPHmwU2Q5idjkY1U7
	 9BICl9xAJXI+A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D882F780043;
	Mon, 14 Dec 2026 10:37:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 10:37:51 -0500
X-ME-Sender: <xms:Tw0gaxI_zfHR1Wgk6ucR-kqRAekSKuwnaY12spzLNNQdJ6sTHLhdOQ>
    <xme:Tw0ga3_aNPcDTdMPLouG2-mjDTdxyKVOBK-gNIsu3MFJNrrYWkbHb-bZp0igqsA11
    5LCbM1lhqFGiGTtk-iIBGlWI1NsyTnc_ZzmMAdUw6FWFVetNnCPwR9Z>
X-ME-Proxy-Cause: dmFkZTEI7gLQU130uVmHbD3rPbhfrpOJxUVNh5wlO1pAu5RA1hk3Qa7hnOEH+XFI3nLsI3
    jHQ8Qtk9yGcBj8+O1P0Y6nbkGaOEqUAk3GwmrqRyoeAHol+3Jt1o3NwYYYmqmWHht18KI4
    kIshI0xpBzXCbQOKYXL2Xkq5fneq0DVcv06oNyTsBpJBtGTbHCKQVNADP0UIl0v9IVX70O
    K5GAUbD7tli8UvUADf3nCaHdti0IDI/zeBkOSmeYJACnhK+zfsr1K9RGJ/e4L2MwZIOM2Z
    5D2EIkpfSuxbFf2E6qW5HUdka41xKqs8NfRQbMFPWAHn437AKF8biKIs3RQ6QXu4m0bpZb
    wr3kMm45UcvjevRg9dpk+iKLCKuwxnW68K8XZYEZQjLYElOqyXfbvlindEx0tTeSxO+evo
    XBCi4gQqmFjngRBrgRlnCiuc3NBtcpmSCoB2tKTcfvD9eNUhNYtiUp6zrlKZqzd9HYSmgs
    JusoBaXvk+ElT1kxxlat7IsMFx4dJQ74XKyD5bpxM6j4KN0RFwURcqHiJZ0pFLwgSnS2ny
    mWQIqirONP88shQL5jof0lYkDOKS3bhdRZnR7yonkgfo8IDmti1OHd0bKx5WqimLo1Qbiz
    1Ndn5ET/OivyE1F4ENszFq01AjnqISStv77aruAY9c8XzyY9I8TWJKqXx8cA
X-ME-Proxy: <xmx:Tw0gawb77rILJg3YCkYl-akPBQTfmCNSdP4gUhj4EaTSeqgK4BOH9A>
    <xmx:Tw0ga737cZTStem2-AFQH2wOl6Vnb-JVlJTpAYibI2cMtwRZVlFMGg>
    <xmx:Tw0ga7r59l1kVLl5vSBjArGXDZbK9w-CD758CMI9czijQrE3lNKP4A>
    <xmx:Tw0gayNXyeHu3GaeZNP9ABMOTC-qC4X-iXkMrFOfMMYRDjn-S4-0Dg>
    <xmx:Tw0ga8rE7Si--lwuwRlQhawjqmAv4jxbWKmk7814DUUr-Xo8KLyGqhQb>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A66A0F6008B; Mon, 14 Dec 2026 10:37:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A2LqfJvyQVf3
Date: Mon, 14 Dec 2026 10:37:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Jens Axboe" <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
In-Reply-To: <20261214150717.GA3494@lst.de>
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de>
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
> So we're not getting the proper networking fix for this?

Maybe I misunderstood, I thought you wanted this form first and the networking one as a fixup.  I'm happy to send only the networking bits.

-chris
