Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074894;
	b=aeoLt/ePn5/Kjlb0JUu3VJijHXmD6pEhI2nK3L3dE/YnoTCZsNj/laaEifcSRPbLGGJo
	 ujffKgroNsGDbdGvxKLnp+sm6qByasG6JlQQQWLgpGIkNgRyGxYIy1E66Zs2p4YbDiHzn
	 lhZFRse9y42BfI7m6OHnER6jpS3sJrKvY9znP7P8xXPQHmL4Ol9J2AA4Zew0mUbWv2URs
	 kk9SqcUEHP9ZJZ7q4FmUITVFQl7Gu9D+fDpGM4KpZ/HSsJ7tCO7T6auizT42uuy1fB2LZ
	 Wc6OnZ/jFgTtfQAj73xl0+51OyuNmF0pwd0GRCNUGQJvH2mFxGs+qmmeGdtdDh80x8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
	b=09hWTZgEN5JoGuWAOz/O1x7H6B9nzFfOVzz6z280F2a1yXKV+9Mera+dOsIapOvNibnJ
	 ZzTsm6eU0UfA2IvBtqxI2vO/qE19WaoB10Ewpmzu4UQZnM0MNohP9IPNT8sgavaEbuik3
	 jHKx1rfEr1I8XfH70v05H6XDB6lNTN57YUvd1ZrkkE2sQJN2aD2vKuMJHjlE2EdQbR0bi
	 QSQ53sbgIl+aWllub8qumvbnedCPP481+ZI5Tl95RaukJwEO3y87ctHOyK1AEWnC+sn5z
	 ldbpR5/HPEARJ49nUDA+m3uVCyBbBdmvrr+OmXVPmJQy6X50Re6UjxKWblZPpHU4fGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Usd/Foao";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48C9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Usd/Foao
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfc4c7511so2261254eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074893; x=1798679693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
        b=Usd/FoaokudSmbkBArFNoA/buL7TpwJ9ECSvyAxVne9Dtej7qMXvyPBls+1+inwUSa
         YFmIqEsq4Ujz/peo4EoSL+8lIIuS2bi6O8QwollRxv6GXaXb5QQPLjAswyBopPL9O0WZ
         r2miWVp4eKgokS0hHX31H03DsJmgJgtzAhzG6kXw8rhzmDY3n0nHzSkLep+phNaRGQet
         ERIB5avueHxZ37G5Iha3FB3kFWsVg+HPcSAOG7d7dZYyC0Bi4VueH1oCUKJR768ViLCO
         UW3JR1Mw20NXclbmeJDMes1Q3WbK1hsSeZu2kq9Sx8UgJuVIsZxDzIl/2/Zuy+oZstBv
         L2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074893; x=1798679693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
        b=NGLdBrwXDsdeQ7YN9n8aD8rp2a6IjK0SSmdYZHw7a/Aq8V3VViURfZvucA2AsopcYL
         5hCKdBxZNVMxq3ebM88v73HszNfrDqu5TAoQaVjQKxJItLSOrtCki+7hF/5lFW1v5jQF
         9VL3Sae8mYJuDIa7afURLMrmnlvqD8/ExZfpMA0Fo7xRSN5R9wvNt7bRDUiWh9DparAV
         B9IQxdSThop3JR9O6aR2BUlkJO6XXDlFq7GM4CVpXXqF3ZmoT2H+hZ8O8A+iWpWFavia
         aLSMTOyCno7+PQXYqYBEK9VGZ0iQUlMcoMkbcE15vWgPyEGdpinZFsWJKNuDafGSbqiz
         guhQ==
X-Forwarded-Encrypted: i=1; AL+hErHe6uhggVxJ3z9TpPwauZ9X6jh23cJsjM2Z8UXLKYWCJgU5HPqa3WA7iFWJBzYBw77/uAo9PljJQAqs+FY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRCDgGmeakNjU75R1I1UQ0EsJxSw5jntX2G6N8m9A3E/QbjT9E
	Rn7GpEwxaWQTAmmosmreCKEeDR08NSJDOUyRPt8bSCAFRU6I//faQcQS
X-Gm-Gg: AZFdTZf141vIWXEaod07qQuKo4usjJ+Sv2vwY6LF0hKAOxEbJO8/ZXbOm3OqL9Vmmrp
	jninuuOcsqgzeF75iDXWNh7fgNbDwfpDNR5CQqbGx7+qsWAX1/mbczSOUei8tZmQRU7fjaUijOf
	Eh+oDtvce+VPs3y5ZeevnG1l2E6bbPpBysrYXynLJyOTmEhej3F+SRzSyxjuADl6bH/wuUPIknx
	peHTYoUT44/YrybqQ9RWXZ3+aa+8oo5muzPn2rXWxmhMhdThZSqrCWi2g3fgzqooOFZNCbYhb/E
	8pE3BJniGbZUBdwlfQ7ACImqGegHY70FKTSWhNq0/JEfAKkkeQ2oDsdR0wHIhKkdCSWwevWBmNF
	NIkqSy1j2fc/dQPxtOwt0SgJ7Cna7HwPNRuTINSUADYlE3MONuHrSwBkl9j2KybDCJe0IntT4iM
	pU/QmRzi4RcbPCj8TAN2tGVUkGbEYy+X2TlxjhXn0CX048U2EGoyaLaeANcF5yxhBxgofKL6/5t
	BkNv0BSHAKil87vStmMfQh6U4qaubEo6LhEstA5mL0PKm3+F8DHk67Gz7WiNFZTF/VTnPxtV7I9
	qNoR3WruzOuYiN6MRPLBlJ6XShmCc+wcCKrIHbuYs7MAGGh48hb2Tj1/IfC5tFYfrRvzBGXSwow
	VqpfG1iMWxQ==
X-Received: by 2002:a05:6820:4d02:b0:71b:8112:ff69 with SMTP id 006d021491bc7-73ac63990ccmr3607525eaf.37.1798074892655;
        Wed, 23 Dec 2026 17:14:52 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm11893947eaf.5.2026.12.23.17.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:14:52 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Marek Vasut <marex@denx.de>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH can] can: ifi_canfd: report the transition back to Error Active
Date: Wed, 23 Dec 2026 20:14:27 -0500
Message-Id: <20261224011427.3594365-1-sgd1818520@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When the controller is back in Error Active,
ifi_canfd_handle_state_errors() calls ifi_canfd_handle_state_change()
with CAN_STATE_ERROR_ACTIVE. The switch that fills the error frame has
no case for this state, so the frame goes up with CAN_ERR_FLAG and no
error class. No error filter of a CAN socket matches such a frame.
CAN_RAW sockets receive no error frame for the recovery. The new
state remains visible through netlink.
ifi_canfd_handle_state_change() also counts every return to Error
Active in can_stats.error_warning.

Fill the frame as for the other states, with CAN_ERR_CRTL | CAN_ERR_CNT,
CAN_ERR_CRTL_ACTIVE and the error counters, and do not count the return
to Error Active as an error warning. m_can handles this state in the
same way since commit 3d9db29b45f9 ("can: m_can:
m_can_handle_state_errors(): fix CAN state transition to Error Active").

A static analysis script flagged this issue. An AI assistant helped
review the finding and draft the fix, test module and commit message.

In QEMU, a test module simulated the controller with RAM-backed
registers and a simulated interrupt. On returning from Error Warning
to Error Active, a CAN_RAW socket received no recovery frame before
the fix and a frame with CAN_ERR_CRTL_ACTIVE after it. The warning
count for the two transitions dropped from two to one. No physical
IFI CANFD hardware was tested.

Fixes: 880dd464b430 ("can: ifi: Repair the error handling")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 drivers/net/can/ifi_canfd/ifi_canfd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

The test assumed that the controller reports one state at a time.
It did not cover Error Passive or Bus Off.

diff --git a/drivers/net/can/ifi_canfd/ifi_canfd.c b/drivers/net/can/ifi_canfd/ifi_canfd.c
index 9eecfe5a87bd..5eee06c78286 100644
--- a/drivers/net/can/ifi_canfd/ifi_canfd.c
+++ b/drivers/net/can/ifi_canfd/ifi_canfd.c
@@ -480,7 +480,6 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
 	switch (new_state) {
 	case CAN_STATE_ERROR_ACTIVE:
 		/* error active state */
-		priv->can.can_stats.error_warning++;
 		priv->can.state = CAN_STATE_ERROR_ACTIVE;
 		break;
 	case CAN_STATE_ERROR_WARNING:
@@ -512,6 +511,13 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
 	ifi_canfd_get_berr_counter(ndev, &bec);
 
 	switch (new_state) {
+	case CAN_STATE_ERROR_ACTIVE:
+		/* error active state */
+		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;
+		cf->data[1] = CAN_ERR_CRTL_ACTIVE;
+		cf->data[6] = bec.txerr;
+		cf->data[7] = bec.rxerr;
+		break;
 	case CAN_STATE_ERROR_WARNING:
 		/* error warning state */
 		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

