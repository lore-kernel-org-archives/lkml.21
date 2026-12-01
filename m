Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158685;
	b=a8YlwHAizz1md28Y3F8mbzPlbUsehyLXPG5P33+yurpsRQO3oLbnuEwIzekj3mfHGk9p
	 dlJCkNLK8Bani9LJdXTauCh/B84XNAVTXnYDB3OQ96g2U69XIxvkA8RcozOeh3ANqVAKI
	 KoqfE7bV75TsdQb+bEIjAMVVP6IMXpscRC2SMY3zkAvn4cmgyQ0Z9ptpsMrgpLFWQU58L
	 kSiMFm8/wY2YPi/0yZUY0Y1pknEggzITjvOI7/i1EZpUGAJl/OOuqCPw8Fn6HZE1EtwcY
	 CNHWDrL0cMyzVdcUP0jb99WTmDiHTBQRHX5eUdzT47w1Cyvm+9rzD6/2LhqJRv0TQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158685;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
	b=tbir2GIaQV2y2BrW/bA5ilB6Yh5qFjEdzXPKlUTSIkJL1HS6uE4QkiSA2Ni1k06FUshq
	 2ZIPPhSkzYTUp8woffwhvquNM7wr9tnOoFuTsngTkcYNRVSLurY1JwEDGotM2Fyym87k1
	 fEz+y06qaV5Zo0JAKXqz1yS4Z22FScGlvRB6Chku4S5Ah7ytEQPbWIiN7Ijg0Xu9/iJC5
	 i6X7H0mwXPqJe300bLrt5w5N3MuHyyZWqErPOBEAXLvkJ/i7gAyXBIQ0Tf+7tIfhZa2RJ
	 1wD5u15FKSeYZsqs5IMq1FXH633jvr3ceqgVu+mUsnEeu8JoYxUsLIhheCldKIph4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC13606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C8SJwDcg
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7988017a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:58:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158684; x=1796763484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=d/RkqHIMxmPi3L6vzIfACjkANNi8HAchtdFMFadUAQvfTf3sUmFtQCzd+I+BmFcEd/
         jIpmmzmuhKkx5KAH2LsQnN417ORMpXe2rIMQjh1OFI5ujr4jUfyRpDmhL7PkHiD67CdZ
         emkOIk/RBKWPdQjWqYBCEi1U9hAzfjUno5obV3DqM7OvUDJ6IcApqeEezPsE0Vdgn/EM
         OQcwSIs/xcrHWeQnwCzG3JdKMtEYQOAcCj+NqI6cvn5w12gRXkRPCCklTAk+LrmHCKq4
         zrGZ+V5pBCGf2UHGP7zcThmIsLf7yXolScFwKsme/g1UigkOGZ0lV8imhEqBG38nlQ5m
         DW7g==
X-Forwarded-Encrypted: i=1; AL+hErHwMUJ/iRl5N0eMctvI5+IpzGl9wsIpQz/yHTRnl7Ly37lMdroSAVEhfvxarDXi3c0lszRxiQz82HP175k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uDlLIp2Ncnh7qD8WTtbWoyGAEpj3B4GX/Ru+6zo/mTdD3oRvJ
	6VwVbl5PWZAWohGUo0JY5zQh9IgVecELztGoGmo34ABCaRqJNSGutP7TmNpq3qJLyRNEPxM3GL7
	9dlX2FmMZ6j0uSU2zNR1z3prE0mXgAwWUMeo6tIakarfP/qStVt1klz147rd9dYH3t2QpFflD3+
	81AEQ73dnJEOrRbBAM1bm0CG4dK5eX8lk+/jtVKi2RUuZ+j+eSDcBprYg6Uq2uSOhSfGSIvOPmQ
	JrrOI3YVzC4+dZH9nUuF90m
X-Gm-Gg: AZFdTZduu4i8o4+OZgpvJNEM0mOYL+pjcY3mv3b9Tvugj+5IDuNbix01iYhwuRa9yDI
	dpcnZrSpVhr6g4qOraBhpgaVhvp8MIs2xlcOX9a8j6Z4BzVSAU+1GRxgpvmoqjre66LAEw6zNL5
	TWOJqO8PUcapg5eJKqSDJtnswbZiQ0mt2M/Xty6A2QdrIQsYr5AQTVWe4y2mr46wjjhDBad8cA/
	+rEV1aDGQFxFVTq+p3jxW/iFmwQzegPS3Fx9O9RfMZ0VVluXNbUL35BTbr/CwtEF9kARTVp3uhs
	lCuQu6hBiFToEecGmSXUanjCefsLy7UQwKFHS/P6lhzcQJr0uIBURH+c2TvF4f3yfmX2J79Gha3
	zWvzw6pEBbOj459964PY8biFHuUxf9dcd+SiwqypFSkjRTu2vALAyYFkg84jdz1HvkEoPvvIcI1
	bsDjgQF8A5o6gKvWwVFX4aOsu4b1/kIBo1YMLDGRaMnag=
X-Received: by 2002:a17:90b:4c4f:b0:3b1:ae88:5c31 with SMTP id 98e67ed59e1d1-3b41c959673mr39962270a91.43.1796158684555;
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b54034daa1sm8547207a91.2.2026.12.01.12.58.04
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:58:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so68519eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796158683; x=1796763483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmlIsp+6zxiekRWIgatsOMF0220+WqFOKzSdIjuyPIg=;
        b=C8SJwDcguVfxCg1D8lDtgSUVMYe+tkWV0sOxkn84DN+RLyEbrdtKKG9kErB9QrVniH
         f7r6I9iTbGKAIk4tGSaoey6DVOqYrVRLVA//F5vNS2J6F6J9fTMGGJF85l6IZvUGdGye
         FDO1jewBCDic+cdZ2lXVF/q5NRRxvhYJ5tLd0=
X-Forwarded-Encrypted: i=1; AL+hErHO0GQEPCLuVE/BYlzJqhfzSKWLf7fktZKuypIAz7NDx3wWljWrmzwOE/8JV6bP8oTpIlOcyh7OK7GY0Sk=@vger.kernel.org
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146214eec.38.1796158682780;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
X-Received: by 2002:a05:7301:2022:b0:387:307c:faa2 with SMTP id 5a478bee46e88-387307cfd9emr146175eec.38.1796158682104;
        Tue, 01 Dec 2026 12:58:02 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm93609806eec.25.2026.12.01.12.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:58:01 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Anand Gore <anand.gore@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jozsef Kadlecsik <kadlec@netfilter.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netfilter-devel@vger.kernel.org (open list:NETFILTER),
	coreteam@netfilter.org (open list:NETFILTER),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH netfilter-next] netfilter: nf_conntrack_sip: tear down expectations on CANCEL
Date: Tue,  1 Dec 2026 12:57:46 -0800
Message-Id: <20261201205747.478614-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Anand Gore <anand.gore@broadcom.com>

RFC 3261 requires a CANCEL request to terminate the pending INVITE
transaction it targets the same way a BYE would for an established
dialog, including releasing any RTP/RTCP expectations created for it.
Route CANCEL through process_bye_request(), which already does this
for BYE.

Signed-off-by: Anand Gore <anand.gore@broadcom.com>
[florian: commit message, forward ported]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/netfilter/nf_conntrack_sip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..1e649bd2c0d8 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -1516,6 +1516,7 @@ static const struct sip_handler sip_handlers[] = {
 	SIP_HANDLER("ACK", process_sdp, NULL),
 	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
 	SIP_HANDLER("BYE", process_bye_request, NULL),
+	SIP_HANDLER("CANCEL", process_bye_request, NULL),
 	SIP_HANDLER("REGISTER", process_register_request, process_register_response),
 };
 
-- 
2.34.1

