Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930469;
	b=qTXWqVl//miyjejcQeJxR4ATFh8IJGKSvHpH8emMb/TUccDZSr6iEy0nkmL8zuQecmnQ
	 DKcYKBGxI2KTWfPa9IpCOclUA31jfdW3ZzAiMYLafRiDe8AlL5W9Ux9XHM93tRO1TMbvF
	 G4C5ZI2fJpZhGk3fIS2cgtKfwPzX30uJKv/zeHBrapuAAoAp5Zs+qQrTmnoVL0NkRV68U
	 ZKdcyJb4TjomDgMGdyape3F1PbCJjPLpF45MUU9XVEZ3xesqWj2TBY2xZO9Fe5vTPuCsb
	 cmB197uOZFcDCHL3vE/n4TfNw1QBesTrim+/sPojXJaHKBkq8mhOhspHW6I4UgEsexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930469;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=oFcqlxiGgykRjcVkb+Pm+pSUR69lbA3Kzl7iYKXvZ9r1KwHdmqtJv+I+MbfNHw9h4w1U
	 G92ikjUJG89Z/xOUanY9CSTCv4qWzeszfAitbMLsDnmq1A/su9LkxKiD5IeabNEfkFyt+
	 rApU9Ryntg7zcc+Q22vjREue2cnWVZlDp9uDZIe/3rNZmEzZrYvqdkuE3iSXep6O3Qp4y
	 pnSd50XT+8ita6zP1Q5UtQQ7CyJhN0E5cbopnAwK8e36o5XYfxpuuqcR8wjdtIkvjdcAZ
	 6ZVX+Lg71bcH94cluTpC3ArLHp1t4Eim4dY6ZhgRFNmJvQrcNeE8triFEd9aGQUqVTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZY+2eNhz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E895D606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E895D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZY+2eNhz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930469;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=ZY+2eNhzAJfVKV1c8kdjViADYPuBlGYKXUynCOY4NiB9QZcgf1lObHiFCVSVLEQisvfijS
	qHamIVvwGnFJtfpyVdTQMn1oukSzxPssOkSD3Sgm2aG8R63fmQaMDEcrSwUz3/K+h2pWHY
	v2Kc+T7grTuI/EurlTYJW7p3OBFy85k=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-80-gVfGKMALPXWCy5ZtAUpXNg-1; Thu, 10 Dec 2026 19:21:05 +0000
X-MC-Unique: gVfGKMALPXWCy5ZtAUpXNg-1
X-Mimecast-MFC-AGG-ID: gVfGKMALPXWCy5ZtAUpXNg_1796930465
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e521df962so807211cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930465; x=1797535265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=bFTew66zsFDvpIGDicFO3xYKltuIB2orRTNpbkLy8eYoDq1C4Epc/9G0Uf/NYoYiwq
         GEKuSxZkANALOyoRMwwk1Hmkf6ukcyV6B2lQ6SkU5co13YekM3vlCgOWq0Rm1z3TCgkq
         ivGYuJkvMissqutAJ6z1U2fxDLlZZeCjKRm6bY24gSrmT2xCfCOPxJ6Ux8IZSX09A/Pd
         iOuaggFWrWuTZW8wGbeXUjh06DlZi4XF6QOnEpfPbilmFpQtWBpTMSutA0CtiHgOfavO
         byge6Ycm4EjS7vTFTzVt4bXNFHtSO0vMINebrPgu0OodP8T4SbY7+YGLBkl6Qya9fQTf
         V1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930465; x=1797535265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=gai0dJEX09zFtBjNZ4koI1gyge3PtRJ25men7X+GFV4x0MoQLE/l+ZKjKkZsvkwPUI
         x7TMycODnk80uSrv17I+qd41oAqRY9oocBsDcJaQqV14QArrZKbX1zVZkpTOy7/rqo81
         W8fFojSn4MtaHAylF9IdxpDQ4lxOIoWeI3od0EpkgOanp1V7RiMtLTvrqHBGOa8P1dX3
         q/+AGbab6y9o9rcbEUvf21TgI3Ly/gnuKK8eTibDA/7VVxRDY4X0dsgba1VacjfiUcHw
         qXFoynRtGQpaZQCy6Ok3/YJhVCV16RlJQ+DrahfER1cQgChIJAjJKHrUKP3gDhcZZyqp
         /WeQ==
X-Forwarded-Encrypted: i=1; AL+hErFDz66CwmlRU+yn/hl4XR4LQgHbtfgKGmhKn+OxzAvx0x973lgkfp3md4z8gc90+SaowcXT2ceAjZfS0ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hQEucY7HCDNkyjGlL4AtljYpYCWNStLXJkV1a4LXr8ubDfm6Q
	vXv8Dfp6h5uogq/AYwGiwmc+numG/R4JZgph5F63C5ftu4LW5vtgVlKDSIkrkz0kQRR08eH3cqw
	8HQCORQSUADD1AJuDwaQl1f3HDt9CqFmcXXiK6cskh+GPkN7uluDD2fbxzlpUC54O82oYXvAZaQ
	==
X-Gm-Gg: AZFdTZfZsZtiAWJHgFUHtNm9DdEGmsYxWO95tIMgY+THJ+O76v2lHNeIsdIsovbYi0g
	KXo6k0sZ6DmopDpBf+5STGS9PuibCWazo0T0wsUTNXm7+E2Qp3DwdkN0lhmJY9H34QwE86zN1Sk
	xLbHrmHIwz2IiNVdjf+8P5NZHcfHIQlAiX2zpCblukXfrvY3TXLAnkglNLRHikLEhiq2wNGmi2B
	AZSZdPgOZvsDq7Bb/7y2HnFx/x/4VSTffIxtsr0Sdhno1+9oD76WoO3LontKIDYqTkhdrJ5P5Ba
	Ii4CHsFjjucm5o9d2gkjxD8Qvujnr1I+BgjWXL5l/VlcPZAkp88iEws2DwAhf0JPsIuLZRZcof6
	Dm7F+vlQAnHWk1bYt2FeFPqabwbpY29LcB8R5V9Fojka2BeUL/+G76ACzpLJv1oUZdrJX3TFdF7
	KaTCNwT3rgzcfva7AQBKCEdrUvL4UfxfuFHk9O74BAu8q5kiWNkKJ5SQbBhgx0G3Nfx5q4+euwj
	BrQmsuW4cICrpBRwsWCAmycGfqi8zJRRnZn2EhjDZLIZ3wyTZi2
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056581cf.27.1796930465131;
        Thu, 10 Dec 2026 11:21:05 -0800 (PST)
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056271cf.27.1796930464662;
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ec37f9sm2042126d6.23.2026.12.10.11.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH v2 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Thu, 10 Dec 2026 19:20:56 +0000
Message-Id: <20261210192056.3122524-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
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

Hi Xiubo,

In patch 2, if allocating the cap message fails, __cap_delay_requeue_front()
puts the inode back at the head of the delayed-cap list with CEPH_I_FLUSH
set. The current scan can pick that inode again, rather than retrying it
on the next pass as the commit message describes. If allocation keeps
failing, other inodes that are due for a cap check can be left waiting.

I'd keep the forced update pending but defer that inode's retry to the
next pass. That way this pass can continue with the other inodes.

Thanks,
Alex
