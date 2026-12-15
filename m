Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340957;
	b=L4lIpzQnrMogJfs/6hkSP7pgSMy7ulWIbgYSyZ6eH/L5Vzmm8Zg3lAPJgSD0DFk9a6/o
	 kshujQcWk3cf3LWReUYnK9QyBb3grmKP4v38UNUlcBXfRgKC2MCp49mRUqGm9YKyCWHKi
	 Tl/6KFkQ3L/4yJREEWoNfFcZCpSp/x32EF5454C3CD3yZXsGE9GIEs5tVSY7UyFcgEpF9
	 vAhWVrmRdQgFNgahmUmfMFkQ5KocvWYLZwCBC6D+NAPvGnyoAAveJkhuqxsHAS5gesaoH
	 Q8U3WU6d1wSqONeElVlK/cpJEDerOprOAZEejrh5kMFfwerit1DzNYdVbvKJxV8S/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
	b=o0ZdLiFxxfxq8+naPUb7tGNMfQGOe51zlNCP+kmfm2mzhzsvl0xCPQCYQ0hlZdNbw24M
	 ntaDJoXP+wsBrXL9pNflWWjvObfhcd8pGfPax4D8D5NxuEs6ttpo2QOgu0Osh55MNjxRl
	 zxIoEY9V67OKtwWGqiY1F0CH93a2QgPOJ9aX15kn/ucz7jhPsv6UJEkYgPsj0ASXLwDkX
	 5xVKl9SSU/FEK0CDrAY58ykYq+p5LeWMT1lPohmaTLduSD6Yrwc32qhKXyv86GHG/dgw7
	 KEJH/49qhPXOUhxkWJRNyxqEixBtnhjW/opou69Qd1olMSwevl/AwDpHW7YAomO9lqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLBPdNrV;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B13C606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B13C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLBPdNrV
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e386028a0bso884464b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340957; x=1797945757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=hLBPdNrVbJi2QnPNISQ75P0VCC9TzucjVd0Zk/8WR2KY1WJBskD/LfHX4H+vMeQvcd
         g9Hesrl3XZyI5hDKVHGO6/9l4eXBV2CweJgohC9Be2nAJeb0dnESjojA3/jw+crHvQTS
         mEa3v8WUN8onIwskfZN/tzzwg+XYu/d7QLYXQUJ6lmE1Ny1RK69qtfQxWTgRaGSvIBkI
         vykK4GwtLIuZgf7rsfTRUUKGch2rz09t/DQPsNkxMkHGJorvQ9geDeQroFfny3lvGx+L
         g3pfygSThf7f+ZoAqmwkbbwsLaLEJduBdHnAJRkph0IVUo6u5nKoDtpviXQJX9j2wtN0
         8BCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340957; x=1797945757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=tspAUWNgn0iYz+qX3e0CQP78cSwFoilETKxBUjWlMUWdwA1jKQdNNSn/F19BhlXwhI
         OWJrfPBue7ELUcfrsFVI5/PwuzIOrMYdjFQ7KhgzYV720ZJ1RN8aTnNkzj2fhKRCdFBU
         goT85YJOap4cUQbIadH6uLqgIWYj6dVtlFy1mW+dThBAvvhN7iWSXPh5srV3aYl1BfSD
         3OVSdgz9vrT1+HgnqAD1aaFOR04NUxQbxbQLGEq4MG6cFqyFczlqz/gHRHGps9sWMoiu
         MxzWNhsNd4GzHuu2btqYBW0ZdUPOpudWIpKHx+ZMHaIuLPayeYja6ESb0Cy368rrTf9g
         gI8w==
X-Forwarded-Encrypted: i=1; AL+hErF/lKFJDvdztmECpZmRcjr45y9n18jh74tYnCz6VT1NYgngZFUYZ4vbFfO+fytZ4+1AHnkZCKx5s8iV6r0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHewVLb95ofN2prOqBTxAWRkWXRSVcNmRDUH3RENvQle9km7JmM
	VojAP/SM05ubTwROUdBXs1rt0o4kRc5JcLvX9Orhea2EoG1has79tRy7XivlC9f32ZW49wZL6ri
	kXzsMyePc5/ltuHOP8WbBXg==
X-Received: from pjbhi4.prod.google.com ([2002:a17:90b:30c4:b0:3b4:119b:5833])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5185:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b8e9d2cc65mr9162904a91.9.1797340956727;
 Tue, 15 Dec 2026 05:22:36 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:31 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-2-ericchancf@google.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: coresight-tmc: Document ETS configuration
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
ETF, and ETR in the Arm CoreSight TMC binding description. Like the
other TMC configurations, ETS uses the existing arm,coresight-tmc
compatible and is discovered from DEVID at probe time.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
index 9dc096698c65..90946d07d99a 100644
--- a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
@@ -21,8 +21,9 @@ description: |
   sink.
 
   Trace Memory Controller is used for Embedded Trace Buffer(ETB), Embedded Trace
-  FIFO(ETF) and Embedded Trace Router(ETR) configurations. The configuration
-  mode (ETB, ETF, ETR) is discovered at boot time when the device is probed.
+  FIFO(ETF), Embedded Trace Router(ETR) and Embedded Trace Streamer(ETS)
+  configurations. The configuration mode (ETB, ETF, ETR, ETS) is discovered at
+  boot time when the device is probed.
 
 # Need a custom select here or 'arm,primecell' will match on lots of nodes
 select:
-- 
2.56.1.987.g2ec0ab4260-goog

