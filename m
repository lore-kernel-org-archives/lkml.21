Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089506;
	b=BEMxty7Hr2vGLOFet0+1sWjHypeS2IqrqOhPDfGv2FXgzQ32/O32jcst19siP8gfD04d
	 kmNyJVha5ssWPz3j2WOgzk+ZPIWY+QyiE5RfewqhIRb0ALvspHbmT9W8S32SLElttzEwS
	 2sefiRaVAVCjqNY7kroNXZgknOeyWthF/BHXK8xY/4NvXkg6ja4ruJHulUUyBHGYJIlRT
	 KVzHsOwuCFXginclmJWweUfrAU7fhBm4NJnA40X9kpCvc8q9E1ENNG3dM5z4IxA6HH73/
	 4xCgk7vYklMe7LjnqstmEGqc5+ppnoxM34d0OIieE6M9mGnS4iw0GWonsKziahJWGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
	b=O3AMETzZSIw3/F0ekXSTWS5lB9mczNvlXbAoRdwCTyA6tycUUtc8Ebk7RPM0MpHJxmtV
	 IWSenP6iWPHJY6HNbXdchTGwJGDfNBYEfABO52UMOhNtNzIyEWj33oLG6/XaBPpYqPOuV
	 47lnabdCvp0l1PfFSNUPf65KH5bDvLHPlU5FzUTc4syzS9J1MexKW9QDM54gofdu5+tnQ
	 Y2WP0/RbwScXR3QGUMWxV/cB4Tut5fiPBDpWA/4NEu1Mni3SDtZPNrQze1DqfL0O4SLbA
	 vF4h9RdeWDXJZXt3X/EWbLgCV4gcfcIQyyVq9VhRhA9mE3Dk5ge8X38yrCqO7sY44xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6Lh0tEg;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F00606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6Lh0tEg
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso4162500eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089505; x=1798694305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
        b=n6Lh0tEgEsAwcOP3yG6CcKdMcDj1rVFI/j99GwvV6hz/vNsl6eHKG/yG/nxhoLHrr7
         4dvenmrjiieQnTTZOR5EntUAx8p/aki14HXwWrBeumti5/gqCdOxvWEd5yqbWdM+Ad5t
         +cjOpSQQSY8ZOGawBqshcLTpLfRR056vG+HdngtJOu9vKBIKYtNvsHg56++o1FzILWh2
         DyQ0st6FicxcjhuoN/pqv8Q2ETSZUtAFThn9fO8F/p5aK6qaGodqJo08XZb7hzzzPVI9
         vGOHJFJ4Ns56U0RUe7CQRj1qdk4WwTmf2CkiA82ZrotCnPPHD5SI6muD2SxDfpNudOeW
         DNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089505; x=1798694305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
        b=RE2wTNVeQ5Tc/9ozx69fp6Z4f9iGUhmjqq5oRZrn4MyQiV39Wmz1ncre0NRoXUvnFk
         LNCQ2zPGON4qBvCwR87iBh0zao256uaYGoz9QXcvWbBPNi/WgvCgZJtKZUm/4ptAS3fN
         B/sY3nq6XvJ6ZbPYfHGVlvVBP4ZtBzM7sgS/X2VrnpzIudJz0HHog6VD3IYq+D7hyCOY
         Je6Yg93GeBuQOY+KfcowIwAzvY1gf1KO+xhMG22EF7EtVQ25CK0+ztR4HwHM3YUu7HT2
         PNR9y1MBkKaIj6tqfcjzgYxg+iRFNpfAdWHuhrNtjOnQ8bH1H9dvyy9yv0dP0NdndJhz
         EPIA==
X-Forwarded-Encrypted: i=1; AL+hErFsfMsPdlaiwCrqpFD2m4Z0E2NWmRjVmiVzZjmUglHVm6sQzzai+8QHE1CBudrhv+aPWaWKRuHvloa1l1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKckEC5IZYufawGSaZGOOCFd/XyCfgSv1SnvwpZNcj7fjo134x
	HA+cGGRQYq3mar8eixkS4ShHglA6aUQKTIp5w8Kba+Uv5I7zbwKFDgLQ
X-Gm-Gg: AZFdTZdRMZ2aZqusKWXde4123LfjT6y3CV/kmuYiPZuuXTJPpAiDJi0By8R1yHLHDzv
	f1qFEfDuRfdJThrd6yu2HYYOoPgsu2pnDSGGXPJ1r2PVPQbk43G+2LZOMSkNeDmaQRXPs6KcaOX
	zM05CvzsXt2rxmkkQh6bs4pJwxm0bhAsip4z6Uxqh3u/qEOIbVGcDvAl5BOsi2Psepk03oAH7s0
	LoxD+s65IiYHrYQsad1N4u/Pydm9ROe+mC0yXp9soALZk/K2WyxSTlBZwTUW4wxmDqZ0PN3OEYn
	gc3c6ngvvu7StBo49L+jT9qtIvDqU54mT9mkbAZRJpb7EcE+ATLdyajEuNse3eCqIxylZrUNoyr
	zuhkoscQOKs7ienz1Bu/mlPg6/PDwPOLHpbB/xi7muv9ue0D5v5Nh8RRrS6YtQvQC6MVpF9QyDF
	OuoFI6fidP40PjuK/Opv6QTBQuJBW7Jhcxn3Ij6h8/rfh68m9AKfSPHTusws+JLBcS4relRWekC
	AB54lfo/ON99byw8hglDTlxZ9dCQQRTd1jX42eNHOr8ylnjFGG6bNrjlImc1u19XPobFdv07sQh
	oFr2nZh56AvnAVRqC9Ls4gn72ivXJycMrfBZnvqx/DZDDvS1vJeZ7HKYOQjSEH+YZtg98X9I3WM
	K2mathi/8PJO7qPgmNdQORJm0zqxqTiYZWDnWag4=
X-Received: by 2002:a05:701a:6959:20b0:1b7:7637:2517 with SMTP id a92af1059eb24-1c9b75ff4ecmr6935449c88.8.1798089504979;
        Wed, 23 Dec 2026 21:18:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Vicki Pfau <vi@endrift.com>,
	Denis Benato <denis.benato@linux.dev>,
	Roderick Colenbrander <thunderbird2k@gmail.com>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	David Heidelberg <david@ixit.cz>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Input: ff-memless - fix live updates, state, and timers
Date: Wed, 23 Dec 2026 21:18:17 -0800
Message-ID: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This short series fixes three bugs in memoryless force-feedback effect
handling: updating started effects with stale replay parameters in
ml_ff_upload(), clearing FF_EFFECT_PLAYING prematurely across updates
and gain changes, and mis-scheduling timers for infinite-duration or
overdue effects.

These are standalone fixes and also establish the FF_EFFECT_PLAYING
invariant needed for upcoming sleepable playback and suspend/inhibit
rework. If you have force-feedback or haptic hardware handy, I would
appreciate it if you could give this series a spin and let me know how
it behaves.

Thanks.

Dmitry Torokhov (3):
  Input: ff-memless - fix live updates of started effects
  Input: ff-memless - preserve FF_EFFECT_PLAYING invariant across
    updates
  Input: ff-memless - fix infinite and overdue effect timer scheduling

 drivers/input/ff-memless.c | 81 ++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 30 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

