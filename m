Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094020;
	b=JTKdaeHGrkdELFahKNqoL1H3fU0M7ja7v6prJVY9ELKvOx09ReKWmSoZoPJUkb10MXto
	 tTgKNMJhKt+hr3qTfXHwN8w2gEjlwjiMlMb9t45katKXoL8cEPXJfpWGuYqsZUadsF+7K
	 E5Ln3yO7Ok+C90i2ynz1v8kq8Y51PJWSutFZ0PDbNUIiEkjXvHljRuO3HSz1uSKvenXnM
	 WipzUQde49EuF5Q2fg7datO3mKwl/hZ7uPq1yRUeWtvBayPrqKlcyYtwnmmuErjRPr4dK
	 ynnqYXhsf/Mya6iZkfoGMy6BkRikdCKpNKvynTd5b0uTslgtEsZP4kTMafOsgvsQbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
	b=I2JXBt3veVOcMc8t3xJYqdlMpsnXVAP6Q/JlAOkAgN+mR5sJAitGm+YnzoVhdvm2H4NT
	 c/VSOBK8XJiUXAPpXETS0vSmoBFMw8TzaWKzRELvQgrvlnNwIRLWvMAOJj2N0vyuJJ7Rq
	 //jJnlT9A+4wXtOTS5enAUfHTvT6tpdM8ZVk+VuyL6T3cGCjrY3nnCLfKK/GnHw/JI+iW
	 WuAhVzf+0WwbiR4C/706VkWHMfRwOzFjCsSP3xFnqgRx4nPfCQOxqtpZy6xZOWNsmJ21G
	 BzXXpWXcrpatoJWcX3CLt5+NtI7JqFSx7TwWfNmB+kJG/gzoChpd+OlKcRzVoY8Nsmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4mXI440;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E59B606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E59B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4mXI440
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2749814eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798094019; x=1798698819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=U4mXI440LoNhpQt2UPZtLbLqrP4ON0aCWNJLsmtym8J6Z39CB1PPXnkLpiSZSYiXm1
         jzsJSHguUZvhrJs5oQSCcqyj/T5Uq8ViZJ2QAukGILbkv+3B7aXyi47JIZVTHjenciSW
         QdUfeu4l2XjhfDdYr14x5wDIcEkN5gNvTjxTjVXLxKOkWnyu7e1+okqfoXtG704r0meH
         Tm2sHdhCNNByYofQwNi2xYdrC81UizAiB/uFqiLhPnQpMSgHkpQ03zdf0/kYShcZknW9
         yRRKnhA916z7OW9lNSREp9JzzTh+sZ7/9tfmyzwE7BrADeNADGM1op5uoAQM3tcPVPRP
         siGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094019; x=1798698819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=OzUpAJat3vgAqrlaMlMOFrIHRJS3WXxmGtDw8SxIVffACDZbBv+gIci9wu86hoyGl2
         gpq4ZhewXFcwnTemVszD3evYaw/r30NmGgP2fE7yJrgOSs2BSwoMxk0VHhVPWapFWbBH
         CQO+IbNpeOD8LgNd3TzZBTt3JbF6fhfC92FFZSUY7xHpJfU8gZOUTffe354Bo5NAUkRJ
         IrP/2jQ2+2Y0nd/5mJ7g+BJMg0YM8VPHifgiX76ksl6+qcO2T5VDN/KFxU+OOiOpUuaY
         jVHJoEqeYuuyP265aKfn+1xtq3Mo/Burxkt/Sr+nvP75vk77Qm4OG2HM3nYo/1Ejkn7F
         C1Tg==
X-Forwarded-Encrypted: i=1; AL+hErF+8gySq1YsUbBpdQnpHL702SfeV+pDwjzXzPRD9AqTz/3o202SJU3g1Qa3AU5Qo4ZGRZt4jNG3E+uCqqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPCNzI8wQby6DwqPxnVynPxcUT/F30c6k5PGfk17+dpjBRl3AS
	94DBwOnNbljDQ48lfNSt2kfOTmX4IPsMVWPrXi8bd/vrDoKbSJgdXTox
X-Gm-Gg: AZFdTZeMOjHDAa6doXV/BwJzD+WcQioKVyTH1V0xtQzqNRd6KhEMTxsomrMNvPxBmCO
	DqTp5M1KhAW7DawqXrXhs8dLKgjVCxCd7+jYce9mESU7p5iIKhA6yAB52GXRS/JU5WOLTt+x5Q6
	Fb59HMlDjou6J+gpKCbSahel98GmfY0+6Vn3XGbPo3MDlF0daZpdvdVz5JcAMOhZM7Tn9Y8+lTf
	g4Tjc1OX9bgTOgvTvDPkJrptBwQWlUbpVB4f7fz6otX3XdaGr+P9uq9IpVOH/3CFu291FyjvJ7o
	yJRArt838IiJtztJBhafGjhOAlJ/VUCYu5V5uEP8v4IiZ7YqoDyhWGG68GimcRivUwSS5YJDtbZ
	FfV7mzXRS+0KzrLnNlnPQ/+qDUkwzo5FIlsERLgmqnsgKwjmofERChnIVn2G20gxK+pvQoJpu78
	ODJz83lZGZB6bIAisgCzT1ImccJv72enfxMuLohSTKEiZHkF19l+QGGA29+EewQz4mwXwyXwGU3
	fqK3u+n4Z4xjAiB/9DFiPOupYUJr42ljxSOn6jWoj7bSzSj+eTJ6PzQPYzSAiimjWG+r4B2qVRB
	G3OIVkF7fV3hY6yrcrF1v51/ng7uYBJfNnXbWhu76AZdzfPff9XkRVRW1HZ7bFYLlFz+Drnfnhr
	qblcZEG424VwSUAhrIkA=
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr10907476eec.31.1798094019015;
        Wed, 23 Dec 2026 22:33:39 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50851489eec.26.2026.12.23.22.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:33:38 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: janislacis06@gmail.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 13:33:32 +0700
Message-Id: <20261224063332.369696-1-quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com> <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com> <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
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

Hi Janis,

I checked. The series you linked ([PATCH net v3 0/4] virtio_net: fix
out-of-bounds accesses and a heap info leak via the device stats reply,
Lianjie Wang, Nov 16 2026) already covers everything this series fixes:

  - the unvalidated vq_index OOB write is its 1/4 (including the
    per-queue netlink variant, which mine did not cover),
  - the size == 0 infinite parse loop and the reply-buffer info leak are
    its 2/4 (kzalloc),
  - the reads past the reply buffer are its 3/4.

That series was applied to net-next main on Nov 19 2026 (patchwork-bot
notification in the thread), so this series is a duplicate. Please drop
it. Sorry for the noise.

Your comment-style point is noted as well.

I am boot-testing the applied series with a reproducer and will follow
up on that thread with the results and a Tested-by.

Thanks,
Quynh Anh
