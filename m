Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655843;
	b=ZCvwphIA3IDHV/aQxc8JiMoNbuTF2emQCsVdllglcJ9iymsYWxLpuS2OQBVY/rxk9Ni8
	 whjizk0EwrzhN3CRP1kjfW4hUCdXE8DA8HnZR4BXV3kxGm2+dS30lzltQHb5UNvd4z64f
	 L5cDGASOdoaLWP9Av9fNWhoSDVI50gG+fzfKkoDCm5z9fAvRWWr0KZmq7d9PZOn1jrNsx
	 XVcz+Xsc4Rvqz9lxDKO3ju3021q5ZcGsN+9BGZNOwI53oK5jmz8F52WY9e4gSAK/1S5Xm
	 ZSTndtXxqdf0F90Tx2OCq3J/WLIMGN+l2xBsgaf5M1H964sjKW29yXYBsVzhelZ9mAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
	b=tPZa0ElEBxeqVe0Roriijm2I9XG4XV4gduVl4c5D2epd5PIQfbsCoFzlnObYOW1At5Z3
	 UxE5kthBciKwZIGF5alOwrvvAGmZoqJoPgusnCw2S/X5yDtkFqsMcehkhyNvd1z8e4/xS
	 WphJ4apJiIQR/BPGYI0i8HtYFD9MApK/jZhd8h7SmMyy1c8UQizClRMZL/vg1T0DMzsBU
	 IE6k7WjGlJ2H5N83hRn2H89g3weubOe4uxlRk+Utj7Fjyv4nZaLD9i4boGVXjCZWtWtaH
	 0XjAMuAlr69g2cOGsP/M9IoaVBHy84NIjhAh3lirbqm8WzJyzgi+a54vKhIFrPTdKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD577606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD577606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqJx7RR2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3592499f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655841; x=1799260641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=lqJx7RR23gi+h2Xe+3Av9JO9tcoyPoim+g3wiPpbfKZGb3MQNCqR0foG7MsfXBH5q+
         QeioHpFtcgZ6KkbeFpsq5QsIQyQ0p3glBVnG2/yFGaTdS5q2HfJNVq8ltV2+xNVP1TGo
         E+4ZmMiQ/vFMmktoXAilfpxQcSsVRWqpH5cHaWIgro37k3CVB/fdLay8d6WeWxmiOuBm
         EvWs7rX0JfqMFSRjMy/yM6QST/J4YyOpgKDczCR+UfA0DsvJRWyAzRS/Yad4oc2FaTG/
         iwo8m+rvn4QxFwsWoLrH/zBmgAQz5xJ1bi6HZqxqbImpaORCsudXNLB0vKS26caEQSfj
         Japg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655841; x=1799260641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCJz7+dsNhY0hAV3AL/U0XHS1ui/fms/kbfDKGwmGpg=;
        b=Kd3nux7rd6SC7pmshbnL2kdZDnIONjCnTVA/HJbGzBLqFbhETKgITeBWgpI3LtwTU0
         7TrQvla5xpzwChFyTVovaavRRU14rIyXJ2x57ZDOUTgnJgnGp1vZPATOIlbVRXcfzsPU
         2WkWHmhXb9x7KHa09DPn2u7jmdV1WkQwFbHAMQphB+Fogd2Z2i/D3ZdDMSr3aX4K0sc8
         M2Hp0sqIJWKhg9CL9/HHvKFLJuiTs6ktFRRk2MfisF04oODBt4xiQxmB6+m42UT21YNg
         fGFkz4Ye8KKEH+po3WkbVhaRefG1ubXR79FxyVbLKF9C9dkz4uKDcE22QP1UAZ/fcbC/
         3EUQ==
X-Forwarded-Encrypted: i=1; AL+hErH5aLT6rqJ5SZZzhpUUTsN8ocOV5ygWf+btWMUQ22uwlvZ7uXzZcOphGzTy156b1k/3cAjVphPspFZOwqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyZdoqUxgOb7BvvUXtGxqMQRYaYmpY79hERZpNIpirY2nPWY1h
	/66VaCxznFKe8K/q2HAZNCQvc2Xeooe5k1BkaDRppKiqXCQ3NprJJkrU
X-Gm-Gg: AZFdTZcP7TWcnN2d9IvD9mqdmO2AdLa8t/PxrRroXsPobK2HnkYLzlzqqCm+YyqfPik
	WE5QY8347ruCgKln8j7nEhNniVdnbLuzlrXQ7an5qg5bVoTvmOWUwnF6r0WjRXkCM042NfcwAds
	0T2oAeKV4d30q/vDO3MRnwQrZAltJEXsRMii6TJRKdwoAGimkFObQAlxgt6/yasAaoq2G4r7Mph
	3sXC32HndOql0hDVNenRh4peQ7CpupmHZuiV0dPPiOHKMIHEcAubT6TOt90+22iXQDJQmvXMmn8
	lOwMxZDaUV6Kxyp3SWiu0kcOW4chMQIWG/hPPr2QNqzb5muYTChBQTp+5hO3QQ2CoYQ+kZU35nS
	Oa1o2Y57DVGhhkPLNPI8hagcA3kVQ3nft1dBgBwmZKRuSvxXw5EsA71+xL6cTGFhXmryurDDKjC
	wWm7U4pBgAFremasVkrCwk7BUEZGz94DERox6/coKRutEGY049CjJ4q5kz8w75M1m/LsoNV+lof
	5qy1dqLO5Fdg2LAO43ekdN9AIlvx3TB5u1+xvU8QbdNkJ5ZdNx8Doz1H0pUQ20+pbP+tZmmmbmD
	+nk5rHkhuyNf3jlXfi7DpTeiNtVG0GZR2jc4t+4G/w3SiEDY2vdDHhTq3gY+fZ/I5wsGSdAJRII
	Op5eFsl4EzlixDvvFkD9giYraMO4AzUxXMPQB1fPQxJs+w4GmsLSUOWiCmGfIT8jguXKOxpRRPd
	FuzA2vwOFmQ6xPKw==
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr419540895e9.26.1798655840906;
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:20 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 1/4] PCI: Don't release windows outside the reassigned hierarchy
Date: Wed, 30 Dec 2026 19:37:01 +0100
Message-ID: <20261230183704.20702-2-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

pci_prepare_next_assign_round() releases bridge windows so a failed
resource assignment can be retried with a larger window.  It selected
the window on fail_res->dev->bus unconditionally.

For pci_assign_unassigned_bridge_resources(), the next round only
reassigns resources below the bridge being assigned.  If the bridge's
own window fails to fit in its parent bus, fail_res->dev is the bridge
itself, so the current code releases the parent bridge's window with
whole_subtree.  That also disables unrelated sibling subtrees below
the parent bridge, which the next round never reassigns.

Pass the root bus of the hierarchy that will be reassigned (the bus
for pci_assign_unassigned_root_bus_resources(), and
bridge->subordinate for pci_assign_unassigned_bridge_resources()) to
pci_prepare_next_assign_round() and skip releasing bridge windows on
buses outside that hierarchy.

This is a prerequisite for assigning the bridge's own windows from
acpiphp_native_scan_bridge(); without it, a failure to fit a
non-hotplug bridge's window in its parent could tear down sibling
subtrees.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/setup-bus.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e9b6fe8ee52..33cf2629a6b 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2184,9 +2184,19 @@ pci_root_bus_distribute_available_resources(struct pci_bus *bus,
 	}
 }
 
+static bool pci_bus_is_within(struct pci_bus *bus, struct pci_bus *root)
+{
+	for (; bus; bus = bus->parent) {
+		if (bus == root)
+			return true;
+	}
+	return false;
+}
+
 static void pci_prepare_next_assign_round(struct list_head *fail_head,
 					  int tried_times,
-					  enum release_type rel_type)
+					  enum release_type rel_type,
+					  struct pci_bus *assign_root)
 {
 	struct pci_dev_resource *fail_res;
 
@@ -2200,6 +2210,16 @@ static void pci_prepare_next_assign_round(struct list_head *fail_head,
 		struct pci_bus *bus = fail_res->dev->bus;
 		struct resource *b_win;
 
+		/*
+		 * Do not release bridge windows outside the hierarchy that
+		 * the next round will reassign.  For example, if a bridge's
+		 * own window fails to fit in its parent bus, releasing the
+		 * parent bridge's window would also disable unrelated sibling
+		 * subtrees, and the next round would not restore them.
+		 */
+		if (!pci_bus_is_within(bus, assign_root))
+			continue;
+
 		b_win = pbus_select_window_for_type(bus, fail_res->flags);
 		if (!b_win)
 			continue;
@@ -2281,7 +2301,8 @@ void pci_assign_unassigned_root_bus_resources(struct pci_bus *bus)
 		if (tried_times + 1 > 2)
 			rel_type = whole_subtree;
 
-		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type);
+		pci_prepare_next_assign_round(&fail_head, tried_times, rel_type,
+					      bus);
 	}
 
 	pci_bus_dump_resources(bus);
@@ -2334,7 +2355,7 @@ static void pci_bridge_size_and_assign_resources(struct pci_dev *bridge)
 		}
 
 		pci_prepare_next_assign_round(&fail_head, tried_times,
-					      whole_subtree);
+					      whole_subtree, parent);
 	}
 }
 
-- 
2.56.1

