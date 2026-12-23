Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009014;
	b=s03zxwExYQZBtZJjD9nTOytligCNP2c9PxlJFli2kzuNDLIY7LJN4datN0QtAnPscFES
	 QmgS8jZ2Zsqfd0+O3lRdbYM0ZncEhkqUN+J/S4m38hzPJB7KRkM9daO+lvWB5LBs8XS22
	 h+zNWQVE11zzCTZxKCzn2e3fmWAJwXU4V7m9QM0njvNM5SssqAMj1PP1Nv9PZqLHB/myo
	 Qp+8CVrPWI8TfkqvJf6Gyj2VTPJNJzWBH0hLnW1LhjQIpgAB5mLTzvFvu/LW5t6gSo+qs
	 581yV6cX4L56lrs/xuMobeS1W2GEmcoNGEMqa6qVjJtmej/vvejC1pFHq273+JS4DDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
	b=EkiVlPozDmtQ7LnlF7HfIAk+EXAE7LWFiewmwjstFP9VtmRyBd0Kkcgr7LQDK7pVP08V
	 8fXKgst0bPgIGyzNjuW6B3pQKKX85A2/hyPM+HTtfJKWOgWS8Z50wxuvhLIUFcnv5Ypzd
	 kZgtb/5sB+KlKPH8nS8hvMs1MnRgNSueUtV03UMSMdOtIjnOOn5ufnk3hyuLOQsQGP9Bf
	 Op3QwvNSSh/mIm5G3MLCnN1zBBuntwnN8e3JqgnuyAKPoLJS6KQ2HwL0RtI/+Pu1HvU+8
	 JoeLqSyndgREOJQOBF9F9fZjlQUyuiWViHk76XMi6oTMu8YXa8SpJcDHsGCCtJ8cDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwnbKXE+;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2E5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwnbKXE+
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f743644693so10106535ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009014; x=1798613814; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
        b=bwnbKXE+13BNFtFN3bGZHFCuRI7n92i/VyHR8M/gaSaHB29PARUT86jdfGVUIOm8Ut
         c3BJ8qoeEfrM64TuCx1ZIApIt9RQJ6fLn+3cT6Ozcgw7Mh2PFUm8VVmSv3QVkrK1lzkk
         FVTzDisoVlIP+UteGeU0ZfgA+Fqf3aFhie1RvT/UutgjZ4u1pG+HhIZcF0d2LPOpVreL
         ed4U45rkhFqJNIsYwZB0WMFig67dYS0O15ZCfwDjjUu1FYX+XZP72qdVIqYlokFt1Kuw
         OW/1bZFyEx/M0jPQhaGDSVEdRtywrHsZf4HX+mBEmqUkTGXx8Z5gJJ+sZSXpkP7BLBRw
         rwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009014; x=1798613814;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
        b=Ncum2kNWY07EZaK0FkDjYKDAn1MBauUpspZoy7kNmutmA3w5WEi+9+vBUuUhsV5Gww
         gQfOr5Ezr8BJu3eAQmbGbctmY+8CBW++QkluysF/FwSRIL5qFxfShT4FW+VOvd8n2fQZ
         PFDxjBE+tHeOmjGXcUR4XwI49mRVPPWKb4CcN1igTEKaeSEpONO7/SV/Pauivgljdync
         jGzNamDh+Xit047btKuGJuMWnXnZziOdyryQrZ8acUx9iJcE8yJajeZWSKYfyq4CJvQp
         0k+tFuYklGJEW+hc98sqgjp0ePKEKg2N8kG7vmfbZFSMlD46NtCOx28+vfdHAGNtfg9v
         jqvQ==
X-Forwarded-Encrypted: i=1; AL+hErEiJ4S44yxIcgAVXsaDQHuGR5c460NaCgtCyRA0l4RoY+tGA4QwaQWBQUZaoiDX1lOcR45fJlf9DIDrx2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdaUUzWI1KH4ds8oPLreABv/54hrfaSOR/DWJSRnuF7/NGhGFL
	7eiNFywhtbMP8bj7o1aZ+eD4ZqGtbNyN5kPUdyzWrElVbbrCVzlWB1+m
X-Gm-Gg: AZFdTZfQnl9MsJOvmkJWsTfQ5MziZtq/k2Ebb/mgn554pFyUUZAYuUIYruqCM2A+bgU
	7+aGQlKtrfAjvOJgdLmlsIuy5QTyFBdBshltJDRPgITwFh/CxnHJxCd8V/VjlaJTUxGWJuPD6KQ
	Qomaq2OyoglNdYJHmZpVXlnxpiqqqwJuDL2iPTyJ7fyQfjZZ6uVLRrZ+Zzsf66ruEObpze/1vTi
	jB1qfyPK6gjiv19I70GA9dRv/lNecC9ixMRWyMwz5cdYWQ/Nsr8fPbBIjNfuVQOdNphp4gttr9T
	9qh607NRTgx+cOYgvmTssl+4msvQoq1umV6oUYy1Oj2S8n3Rft53UKcmOJjbtgX09i0nE3thn0/
	5QPWRYKvR0kUn6D/j52WL+1VeDelHN/ECKLT08pMZjUmwLg70Enr+nAl4KrmHn17JL3/rGhj0eT
	P2xjxcGxMLWa8gCNPQUza2T+ixo5fkuZzHvVaUOB/XYYPcuXUYoiD+Kw0WJqWRs9cuaeEdVx7yh
	VMhM+s3NfqlTiQYQ8ZiNr+80E6Csa8SPDeD2Jh2HAcJS/CRZKs9aEcbiK4YTRREV/r1HHSAFvAL
	4nLxu/wvFfNHuaRqmlXT2opiTGfbAAxgmmSOd/3teYaIk+hgx8ARQ1diUcV1u2RuhbZ9OMcboNm
	kLT6gmQ0=
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id d9443c01a7336-2f77237335dmr43226605ad.52.1798009013854;
        Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fdc52sm85924845ad.27.2026.12.22.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Subject: [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:56:47 +0000
Message-ID: <179800900787.3076131.17741693885420815262@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
which contains a 200000 entry since 200G support was added, and
translates each advertised speed with ice_speed_to_aq_link(). That
function has no case for SPEED_200000, so 200G is translated to
ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.

When a user advertises a 200000base* link mode with "ethtool -s",
ice_set_link_ksettings() then finds no matching 200G PHY type and
fails with "The selected speed is not supported by the current media",
and the bogus UNKNOWN bit is stored in req_speeds.

Add the missing SPEED_200000 case. This completes the 200G mapping in
the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
speed mapping") did for the PHY type to link speed direction.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682498295.1750510.6111917676203606469@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index dffa213734f1..869477d27b31 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
 	case SPEED_100000:
 		aq_speed = ICE_AQ_LINK_SPEED_100GB;
 		break;
+	case SPEED_200000:
+		aq_speed = ICE_AQ_LINK_SPEED_200GB;
+		break;
 	default:
 		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
 		break;
-- 
2.43.0

