Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076838;
	b=c8gDOvCKuCnuue1Lt/i5MWl7JqbTZlOeVkzFi4Hr1ctvCn8XMxfQc3TEbsWzWlo0El7W
	 Ewa+0N39J/vLW9s2Zazb5B5e3BerXK1TFMp6b1Z09kfKwu2lCVBzvWWzZbPbx6G3e54RJ
	 KxyMzsZj1ZGql9KiCEm+YK8zWuNSBmB8/qF6wfFUaYBvQ8PrUTpX44/g/bZfPOyJj3EwS
	 CIw5N9d5Z32T5t0kbNBQNAUqIYgZNzol4zamQ3ZPJsHg/DhueAqQAMuGROEFqfMJPVKL5
	 Sv4tt6tvg7yw5d6+LbVKJENCrnbkRbAJWCLVts0nQGqQDZ016/x4+aePJhQVlx5e6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
	b=jufDxO0S/Z6pXZy0jff41rRP4eeI6JFGaxSiJP+womElIobGdl5klK/rdSRZed1saKWO
	 +xV8xKv4jfVNtcPTxepXOMOXSUDITUZQa6GAUVheidZ3KHBU46ckDTNRhdoW+AhV/ygIR
	 jaWLeW2pfKjZT/I6B+o3MqxwF+eQS3IJfvd8cXMQS0s2GaGWJve4tNa+XKyAfvVGixYtQ
	 CnfFk/a9JmVZhO89Qhg8xd0m+zbhOQyDHYxkGe8HcXTcqTkbRKRo8DobQzfowH4OZLblP
	 DZFDG3th9gVbHTBJqlf2Q3TzU3RnC7FsuSpzMWIPlWhZhCZaN0+kjZOhX7Rwtk/RUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92598606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92598606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1482095f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076837; x=1798681637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=kalf2WyGZ/AhC62HUbC0qt2rSkNFqgv81Za6ZxgtxoxAEvff+zog2C7IPk4pMV6b7q
         vo+0RTb6Xv/WYa/r4nG8mgVShi2wFfPjtenqlCmPs27HgEoYRqTYn4QG3VaOHwRtWbot
         /Bp7gPJzWHmcp45cUYKX2KgGg31+SVqquykcVnssjEEqAhDKYraeF86n1soVWcJnxTYm
         6AYVuzty/A0R6szkXLIbHGy507Tw5wufxYueoA+ubrnsPBFYFzhPYeMHq2T5q3if1+/D
         JDV7TTYpgd5QLab6rFG9PRFsB6X3gaxr4ZUoDC4I+agRbgrc1kcaunehd97cl2VX3MNa
         u9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076837; x=1798681637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=E53N6LUmIBXLnK+CHV+gfjdbeztDGLpfZP91cgKrwNvO0j41JZ/k+DIOO1p53M6pDf
         p8OU5G37lfcIoVLx7XoJvvLQtzzrWEAlL5/p9TkLGsrXEM+P7yB4ENfKeNF4MUcDYLnT
         W/o4i+EfXZckimhJ1RSVWHjOg5nUY1i27P235m/DeKDK9gUAbplv6NyK2GCt5/NbyjE7
         w1123Mg+HWDqkYo/gNnjIoU530GUCoV8+96H48jm0JMk7h+znC49RBU9y+GFXuUPF/qB
         UQJ3bn5ePnw2x3I3DnYPyFpEwMSo6NQYLWv6twU2OKDzmopMkbQR1FBbB4e7gf8orNsG
         KhSA==
X-Forwarded-Encrypted: i=1; AL+hErFNrmN9GMdRGglT6y8HL2yj3Xt1CvnUpP9cl2jJgJPm1tyLul+kcLvWSvIm83hx8qQz6o+yrbiDRrEkwV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELNbc5aRnSjn9K5kgnRpW8mV4ocTD8CxXT8QlRGmyAQUK1gx36
	WRTRRsg9oQKuRKMRibk9qT1IxChizzzHyqlkMNDMWs5RM1/RuZgpX33h
X-Gm-Gg: AZFdTZeZLps4i7e6V/ExY2I+jpbsLOb+M7jYyuKhex97NbtGr/6jtNbV/VB5i3L+/Fs
	KuUdRuGkSrm9zjxI9t5hjyEa69GpIji8U7WaLLyKP7dLQY/jmfRzjgt+hzeLrjYgHtOu6rbtSEk
	nqoTgjFruKObaz5BXUD4h5ETpO7cyIIYiKk381tOLH1CqIZGf7RwHX+DyNVdmd6LG7AJ5hou2mp
	cOHum9X4MVMXcgwfAx6LQpV1oR+GhDeFBPSYo99xAx1cxcs9woTLpkI+sNCE3Z44DVecSQ4BIqW
	PS3kSG1tV5JHG2KVOEBdGaamlKI+K3FQponGJ3ykfz7dgkuUaFuAt4/sSCu65SKljm6kDONN2Cp
	JRIkMjdkI8kLAk2tqStAH7TTPfKEfSBLyrwfs0j0Dr2EjoV8E21IFmdRN2MINc+wMXzv3QRfxF2
	tommZfaMf4OC7zF2UIgm2t4iFbhVSbN8nx4Jy4Yv0bvblP5GXfzEbxFbC3TrUfobzC3lPX1rbjy
	pL5WoV3AlZRRJHXX0lgJmr8HfGK8EUTIHFnFBYuirrcHTJmu7MmVWXZ9nt2k+HVT54Hxd8knm5y
	eQScAFuGK88Mmc7O/4dwcT2dMTCEB68Gt9UeKRQYEmLWCznA8TwZKQW9hOPFlklKj6ydfl8NzQ7
	SXErCQW8gXNtUyBPpwFk=
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr12101936f8f.40.1798076836885;
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm2852527f8f.5.2026.12.23.17.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Thu, 24 Dec 2026 03:47:06 +0200
Message-ID: <20261224014707.14265-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261223140047.1414687-1-akuchynski@chromium.org>
References: <20261211161608.1773-2-tvlad744@gmail.com> <20261223140047.1414687-1-akuchynski@chromium.org>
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

Hi Andrei,

Thanks for the review. I sent v4 [1] shortly before your mail, so this
refers to its code.

Canceling con->work in ucsi_unregister_port() is cleaner than doing it
in both callers; I will do that in v5.

I would like to keep the rest of the locking as in v4, for these reasons:

- ucsi_ccg_sync_control() indexes ucsi->connector for SET_NEW_CAM, which
  can run until the ports and altmodes are unregistered. So
  ucsi->connector has to stay valid until the port loop finishes. v4
  still clears it too early in the error path of ucsi_init(), I will fix
  that in v5.

- Because ucsi->connector is still non-NULL during that loop, v4 checks
  ucsi->ntfy under ntfy_lock in ucsi_resume(). Otherwise a concurrent
  ucsi_resume() (for example from cros_ucsi_write_timeout() or
  cros_ucsi_event() on PD_EVENT_INIT) can queue resume_work again after
  ucsi_unregister() cancels it, and ucsi_resume_work() then walks
  ucsi->connector while it is being freed.

- Since ucsi_resume() checks ucsi->ntfy and ucsi_resume_work() walks
  ucsi->connector, ucsi->connector has to be published before ucsi->ntfy
  in ucsi_init(); otherwise a concurrent ucsi_resume() in between could
  dereference NULL.

- With ucsi->ntfy cleared under ntfy_lock, no new connector work can be
  queued, so cancel_work_sync() in ucsi_unregister_port() is enough.
  disable_work_sync() was added in v6.10 and the patch is tagged for
  stable.

- EVENT_PENDING still has to be cleared after canceling con->work,
  otherwise all later connector changes are dropped after re-registration.

Does that look reasonable to you?

[1] https://lore.kernel.org/all/a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav
