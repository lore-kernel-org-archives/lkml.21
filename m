Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241779;
	b=QBkSXelqy1qm6dOgjR/K/DztmO8kCRCzv2c7skeyurQc6ZBIxe4mYUNL5mgvOHR33aym
	 GZhBNB5UeyfaVgqw7HrN544msp24hrOPn8GBhRfopx55AGl5MFfsQQxdqntFUg5Q/RGqk
	 xNU+dX0UfCnRzndJk1xyrWRkcqPZuCeSQGgpRI05o6lMBqYO61/GHpTnfuY6Jg732uN00
	 Z1sg22/xtt1rPYcSf4boCCZaxsLZ+j+mg0ByGK2+M0PLR3680iUN+qUsbwu2XZkw1luqc
	 Sbo5KBGE66yDh4i/qH6HZHjeFjbIJZ+eyQzvx173wSBcuecOEWF/KepMVeCNF/gjzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
	b=p2JNI3zPK1+RXshw4U+brviW1BqznzqjJxLgweiek3pFQhtQsKBtbsRn6u9Z05ht4gDj
	 woUmJCq/ViW3OhyUC1W/Dm/J0YqScXSL4RMrBsPFNj5aFiCqyHTP13YG3y5ZQMrWUiDBB
	 tGZT5WSF357RWV3pZRlRL16uJonSKj53OaIm74IajbMjGpk/LTkgYXFbkcLjYIm454W3Z
	 JvPxCm6nhaAaOKEf7ICY+JMpk4E3Wi2xpfu8YQb62aJCYEourknv2gaDq/+4Df6KMs0DX
	 mKR98VO/CxEfnaz1OrtGHjc6Sh7dnzIvix0s0C0uuD8GIsyMzZjVGvnZ+dWnU2sdQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE19606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1579078b9so654232f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241778; x=1798846578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=w9i4DHByOfSZZECo+SYlvMkUlpv5O1L/q9BAF2PGTpzRSEEVj+iJhHZr2s6KU9WSes
         PYUq/Bl9cuXiVVbJSXLQS7mZXThuxUkZF/OKwFar2gE6M2UasXZkbKmdV0Ef5Q63vSnV
         UPwlltCzT4s5lkkusNVgpN/oISrj8a4Xrot0ok4HnDjsQd1RaWOJpBOBMwWbrQr/qsSH
         H/dcJMy8s8i4Nq7qi347hYnn5Ny2PWgWmwhIxr8YExlq5hddWjexUqoqWGi//FSBTF4f
         IXN/mfb+CoW1tLmLyux4/JZi2TTc868UXe6MXuaOHs9pKhLmroZLa5ioCCPDoVYIkiGK
         cjmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241778; x=1798846578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=wYCt37bTPjj+4IB1rNDHXoGc73n99+hq+IDHCoqCJui9lpTah7XTwGUuDd3tYWYrKQ
         WaRB1OFbusCuWhmCZifgipWnEWYmzzaV3sY1y7muVcGVnGl0kvy80lspcWfmA/bTn22z
         oPOz+zt9C2Tzx/DjYKBT8Pyz0stjzRsyZ1ljUGLD6QA9YUTzjFAho3+xZQL97O0DIdQD
         7KtkXw3riGL5G6o4iOMswR0GErYWjNe0u9ZvnLGJ6zMu3KkMk7+XKyqhjHz4hgwGz82G
         yPWJoH7g2EGBj9VzD2u1qjnYvLw4Ff5b+WEn+3lUhfFrqvc48KdsmbQ1azVA0dibqjdp
         9ltQ==
X-Forwarded-Encrypted: i=1; AL+hErH5fwpD1Y6zy0LNxuLmmCkHZv1wNzfheN3Q87iJKZ2DZ+W4dtP1+tEhCW+yAhhu7mRnyfcqwpZ/wiVcqj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6n39GBbn9iZxARC4H4dD+fM/z14AuRPUtP3iSd85lS1W81Rly
	8jtcOGHRXZLJ1pTVrWU2tcRfCXBM3H5y2IFgptb7iTbUp1IxFfgGwaw=
X-Gm-Gg: AZFdTZctwtfgCJqa+1Hbqozm2PaD8VLHI4N+dK5to7dbcDlKuoOn1hG35yJwXgLktsD
	YTK/L5ngLZM7qoNQgOpwxkH9b3oCPVMdIYX0Kts8I8q0bjJ6DylTKDG92eaTDa7+JrHsn3otz6P
	uIZUIRJ5mvQ8mid1uXeaaAjZfo0/PC/UJFgefBO+/vpAVfKJHmKn3DQfRYMbRMdDAOpb0L5zwSD
	4gTQOFJs4FvSSntjxNWmVbbwFgxkJ6hCfpafzc0LTHGkzSc5hE+UgBBMhMXF+u/P2XpDKZONkk9
	a+FZnByKik0Ow4TQ2/tnzqdDaaEx0UT2xwPmXNo8fWxCd19KXgMbeIjF9/YpuLTx5wZmFqKgBHJ
	p1GbztyuxnaznFCdrCEcN1/OzkLGrRGuIHQbXyqX2nYlI9wbMFLzCG2Vp4d6M2ku4B+4tJnQnXk
	RwOncS+MQpeGXRMlsfXc//EDG4vqn7/u1kDSCtHyhrQNNgoRTRsQj9gayUYLAi1PmXIb2EAKlvO
	p2GQvYMMHvyFAc7mN86PbMb8zOs9HLQuHih384k163MRFvwNKduMvGYP/rFQo7E90jZHkCXXDoz
	mjnyVk/Wsg8fWlkyQGo9Ky4cpflTE30mNC7hY8tCsYEAZYucHO0hdpyK96y431eyIGD+xoiGzkB
	9ryBMSNNVCKBJ39I1Zg==
X-Received: by 2002:a05:6000:2011:b0:4f1:57a8:faa5 with SMTP id ffacd0b85a97d-4f157a8fcfcmr4370400f8f.24.1798241777576;
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] usb: typec: ucsi: glink: support per-port vbus-supply control
Date: Sat, 26 Dec 2026 00:36:01 +0100
Message-ID: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Platforms using Qualcomm PMIC GLINK with an external Type-C VBUS load
switch describe the switch via the optional vbus-supply property on each
pmic-glink usb-c-connector child node (inherited from usb-connector.yaml
in qcom,pmic-glink.yaml). Because ucsi_glink currently ignores
vbus-supply, boards have had to mark that regulator regulator-always-on,
violating vSafe0V while unattached and preventing clean initial
attachment with self-powered USB-C sources and monitors.

This 2-patch series adds optional per-port vbus-supply control to
ucsi_glink and ensures core UCSI notifies .connector_status() across
polled connection changes and port teardown:

- Patch 1 notifies ops->connector_status() when ucsi_check_connection()
  observes a connection state change and when ucsi_unregister_port()
  clears UCSI_CONSTAT_CONNECTED under con->lock, and updates
  gaokun_ucsi_connector_status() to reset orientation when !CONNECTED.
- Patch 2 acquires optional per-port vbus-supply regulators in
  ucsi_glink (guarded with of_property_present() on each connector node
  to prevent of_get_regulator() from falling back to sibling connectors
  via dev->of_node) and enables VBUS only while connected in
  TYPEC_SOURCE power role, disabling it on disconnect, TYPEC_SINK
  attachment, PDR service down, and driver removal.

Tested on Qualcomm QCS6490 (SECO E81 SOM with an external
GPIO-controlled Type-C VBUS load switch) across bus-powered USB-C
devices, USB-C-to-DP cables, and self-powered USB-C DisplayPort AltMode
monitors.

Based on usb-next (190437dbf86e).

Gianfranco Mariotti (2):
  usb: typec: ucsi: notify connector_status on polled changes and port
    teardown
  usb: typec: ucsi: glink: control per-port vbus-supply based on power
    role

 drivers/usb/typec/ucsi/ucsi.c               |   8 +-
 drivers/usb/typec/ucsi/ucsi_glink.c         | 121 ++++++++++++++++----
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c |   5 +
 3 files changed, 108 insertions(+), 26 deletions(-)

-- 
2.50.1
