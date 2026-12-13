Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174465;
	b=lG5Ul/FhU4y+eVDIa/rVyGGtkUgHJ0cmtTK7NgyVIafslhQfLQMzhFzsGhFNNPxQJ+Fl
	 +FPSUEBVd3wFKFP9SAr0EioWLbZuIOcCKaFVn2Q7BLmfU/G1JLKeCXzWqTk2Pc1Po+S1v
	 JMNaOVW2NNgBzOiB8oobLt5vafCBmzRJDOq5lxna4QPO7wF7PFQUjNcrEydXiP5YoD0xY
	 FIXaxs9uKDWLhg3i7RPE7aN/cg0sx7TOik5+kQC523/kPpKWduka95aWhn7Gc8sfipFMZ
	 d1AMl9Oh7IxW410OmPeonJb4wk+4+7LweEIleL/uccKAReyQ3YZs71A+ThiYOsfO18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
	b=VwGcDfhDYigcXnrXo93ICmI3E72DuDAsN6ImLjRWhDGhceYk+usMXEx7EnDwAKVtAV1H
	 UjDQL7hZVPmc51ng6u0ACzheXnGPef8f3uoFw+tybLdaOSw10S56eDyulKNiANV1LuoD0
	 fY5srQOnKlkngpGYgRLPFbwvQfKAjznshID/fG4zn4HPE8B8nHjIudaeAGkUfOZsAdX6y
	 WlpeWLWztRAOJJGH5/SGxNkf9Qz6U4wEmn5w5HespQxkqxCFwj7uhRs/fGuomNZDoqEiK
	 tnA9bvtju+so40OODqml07kOFwExCppf7jVAV+9WNs2OS6Aene91xn9NWjZu5aWLYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYumoeBE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F522606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F522606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYumoeBE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21255165e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174464; x=1797779264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
        b=yYumoeBEChoGU93weblBwyeXigUcyg6QAgdHMEC2uBiSqtjqCYxbtt50bo3SzSRhQ0
         IqOxE6szrc2vx5elO2FRVVNkwp6OOhYy2whwhUa2jBz2tXkkYkrAk3E65HPWtzOypqdy
         o0iKgtynn1dmD+PI7HH5NoqWIiuzZyXehLqCyz6rn8dF71Rbs2D8pcg1E/NDKu3Z7BqF
         JP1B/XVsALJmwquEmh2O7zN+5SQwJQ0gSs7Td/0nr6j5/6d6r3rHg7VVEHQm63+H+EQR
         vU+A1IYFfSFBH6loROfEHifiqGDXOhIZ0ikrKg6gcDnhJPhEvUdNaMa6NIn86z8cOOzR
         +ZLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174464; x=1797779264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
        b=zjfnQuQ4Oz2ouJxj2j85RQ3QBntRxl81UCyPyhfjPR+KNquhyVuFW+T2ombBokgips
         XDKuznOjCjdvYxCn260ajhBwJrwSJtWSVr3gWcGTxu/jb5/UEO1FYe8NJKkebdvlosw4
         1YboBFhvvAT+0m2FANp3tPUZHibmRoQuY1wIM0rc8Akxoz0w2IQNrJ4PZU+eBn/42ZRS
         VRvJnO5r0rEH5YwMVHQwtUvd+D8t/IXx3VHO/rGE/woTJ9r5RNSltMRlP96Oe3nOfoCk
         daMUOUnfMaklwUBnFGH6c9Q19mkPP6DbqhcuUTBzUFuii1VhJp+SNY4Vz/0Tz2XvPf7V
         ciNQ==
X-Forwarded-Encrypted: i=1; AL+hErFLXkOgjonrR0aaOxT8133T/G69f6SAk0yS98d/3+kWN5vaWyDMm+FaymdFAVxS/vIuOSDeJIOGr/xRBAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jzj/b4eVm1zw4bd24KzFpNOBknj5WnYGoVdghICZbo1c69vGs
	WqLmgqGPHBDTXnRG6B1paIX7gvCbuvjMdryoLv0bh6S+qdyqqV0LJ1zu
X-Gm-Gg: AZFdTZfSPllpEBPSsaYtpSPthDGIzZJuakYA64S0Tkl+b/NBxHQIfigFeNNmIOI0uJy
	OZAWjz39N1kJlzEwEwaDrWabh+gKsmJGnqrla4/TYFAvJb3ey6k8Z2Td2dtelaJWkLcNzOqxdd0
	CuQnCkfIblyQcboy3WQP1GnBZdcCpK9VJlIfX0dX/TsGdQzXsggJUhhAcPgdiz8en4RH7jUTF5z
	AbgDH4Lb7cgqFQ2YHJG5g6N/wWe5QiDykvyr0XY1DHWRCoMbfmW5ifs7r6Pr1SJIwKyXJ1VD+bl
	cHXE2a6AWELIcUuVVRL1Lw5bEYsAYLdoEag7QXLsm6YbW3t5WRG5Zq7NqhPVjn2UC2JgxsSvkJw
	NmDhzub5wxiPotariFzjdvSKSTLAYgPW5Ge3XN0cFixS+g96MgZ4sIbTMn9M8FF4cASDvUWgQvO
	ghX9zYiAhC9BQq9UqpksrBA9CEXDd9az7OgJRWYB8Duwb2sh/97eFdKp4AgcIVW5Z//D9g3hjW7
	Gk+cgLaMIfPM9uI51qYgndceTijx5HThRlFqDMj6N8dlTdTUdAuXYLOqyOPFbPYwJRwl/MO33jP
	9I6wDbfurslZuThZfs0n7aZnKaWOIEOzi4DG0odXiOxmxQ==
X-Received: by 2002:a05:600c:350f:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc36891fabmr67377585e9.23.1797174463900;
        Sun, 13 Dec 2026 07:07:43 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm144826405e9.2.2026.12.13.07.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:43 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Yangbo Lu <yangbo.lu@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
Date: Sun, 13 Dec 2026 18:07:39 +0300
Message-ID: <20261213150739.916-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

ptp->max_vclocks is updated under ptp->n_vclocks_mux in
max_vclocks_store(), and n_vclocks_show() already acquires
ptp->n_vclocks_mux before reading ptp->n_vclocks.

However, max_vclocks_show() reads ptp->max_vclocks without holding
ptp->n_vclocks_mux, and max_vclocks_store() performs its early
max == ptp->max_vclocks check before acquiring ptp->n_vclocks_mux,
causing a data race and a TOCTOU window under concurrent sysfs updates.

Acquire ptp->n_vclocks_mux in max_vclocks_show() and move the
max == ptp->max_vclocks check inside the mutex-protected section of
max_vclocks_store().

Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
CONFIG_PROVE_LOCKING=y and CONFIG_PTP_1588_CLOCK_KVM=y under concurrent
4-thread max_vclocks sysfs read/write stress (1200 operations) with zero
errors and zero lockdep warnings. Also verified clean apply on net/main
(035e85510185).

 drivers/ptp/ptp_sysfs.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 8e0e0aa09..f547c1dc6 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -287,8 +287,13 @@ static ssize_t max_vclocks_show(struct device *dev,
 	struct ptp_clock *ptp = dev_get_drvdata(dev);
 	ssize_t size;
 
+	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
+		return -ERESTARTSYS;
+
 	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
 
+	mutex_unlock(&ptp->n_vclocks_mux);
+
 	return size;
 }
 
@@ -305,12 +310,14 @@ static ssize_t max_vclocks_store(struct device *dev,
 	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
 		return -EINVAL;
 
-	if (max == ptp->max_vclocks)
-		return count;
-
 	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
 		return -ERESTARTSYS;
 
+	if (max == ptp->max_vclocks) {
+		mutex_unlock(&ptp->n_vclocks_mux);
+		return count;
+	}
+
 	if (max < ptp->n_vclocks)
 		goto out;
 
-- 
2.53.0.windows.1

