Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635507;
	b=oVWB7SGWWFxtU+J/JrPZfwoPn9Ok9xRcSIeRV0+dW6CK/y4tkpU/D4lwwfnco6lv4h68
	 wl4XdIYv9/fZ2Npy1nz+a3+5Vh2fNXfHsFqmmdI8WaDDoj21jSe/fIVhRx52gntWxm/TK
	 P/xniMCwW3sOPpN19i/BH2klwJp11iPUZwqUgMb4xocDNwMUf02yJ3qDngnZYuHBCVkJe
	 CXBwJv9d2UsOeCVwJMI1Y1WrAwLZ8bknJOHffTMlJHlGdhJSxgD9jslvBrJJoYoSFUE6X
	 1+HvEsbG4GeQhD/VdiUrOs7VKexENTF5LbdIbtKYpo0o8po3evL4VTPxDUH5obb4XJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
	b=EAO1gKq2lkMv5qU1YXiOuzWP4uaWqBdrqbpqyFfM1sI6xowcmCqzLddqxIwu35kEIwxy
	 4OCDW3GVQUG0U/9740NSbq+79CZ7iEKJ840TJ9xC6o5vmG3wSlCR518x8mEOM40DUeWqT
	 IhkfqEEl5R2zddDMhtAp/TVH2ezVKIP6r36YjTJg74S2Uf0LChPTZmkVCp8IXoWM2EDSj
	 zjQxYdZMtwfpLpBSZ564r76ocnt5FLSHoAjrMagiPOzsNL7aCOrPgdGipyeSIq15axUoV
	 FXlPqxt5uxDrWLDsk+7B8vhef1eh2bj3SZTl4ohr0DQsSOiF8o0Qwwpb8kbhx3QBIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E538D606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E538D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so27245655e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635505; x=1797240305; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=GDWlYpCsvYPJ5DKu+LNbaN7FXdGWHqWoH9rJxZXgnfvCDbf+XfOY0BrAjwZvjLMio6
         BBHgNVS5YeY0LeMtAGk8wUM0K3qXLS8myVmeLD4tuWO5Up9uAnMQJWwhTCWOatSCunYf
         G2IVElifxPPVvP4pDO5WYSYNh1vlevx8uMcv8uw1hc4nBsjI/MnolCYjeacAIbfgDCQP
         UgYqB3s8txrQrv1ODTMpvc/UEm1k4gcdMxUUy8G+iDE4seZH5bnBJMjDW9pBt7P6d2qU
         M6lir6xFXM5/H0hf6RSkgkF+eB4/ja59zC1z7zgBNZL9DlyATkNehi224Ts3Qvz8XR/k
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635505; x=1797240305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=i7WlmQrRK+TZD8NXLnpsmOznlMalL08DFXzVi+EBll3i+BZdlYBX/hrb6y1CdLmp3i
         QyS+rHdRztYmk6Dt1VquLdI5m1MKctPV7QcQd4Rnd1SdW+Yz2oGttX1LenhbLL0Y4Kst
         o3z2203nykM3f2d/a7O6Bqkws9NcpUhO494KV/Jd5x8NXE0xvPExG2zSyO5WYZRCMyJ1
         7xBnuwLMqy7oOLVMb2tysavTpO1r9qKmFmDUII9xZQb4IA5nBP+63JoWX3IkBUcZMUwU
         cj6u6LwTa+fniXkzb2+Q8C/7rKzkZ1AlFrCaYguA4d7chAX5cPRskYX2u2xd1rBcV+Jw
         AplQ==
X-Forwarded-Encrypted: i=1; AL+hErFALTmI1SCm1SH42TPJYzgABtAyPS80LYlJX0rcxWVPXJMLzxZJzJ+WO2jHHs6JZKvtkWKIfzPgjRQBitQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oiDi+fEbUfA3OASKSSBVWNaevbG1vi+KPS6vGTRy+Q/gQsq4P
	ejojjcWM8iYF79OEGNBoE910lo7RbYlQxt4p7/nuHKngvYcIcd+CY/aggXcklWh5Q/o=
X-Gm-Gg: AZFdTZdfYwSt9oXYpIwwemjUiBnP7BwX3HuvE0t0tmqg7sCteYXbNtj9bmCac56yAoO
	E7Su9yoJikShhgkSRpp0vsb3NGII0BoSxeTzWilDcHLoDtAr43baZREWNSZXZfJzoPrBWBcoiIj
	HlZKFiu1w+4gJPL09DqsCpSGm1Fpkter/CE0GpFZTUjrTJr/1IL0lVmF9I6I2Sz1CbyhQlfqWxn
	eL69sqVlvvKy+vK5Cr1o3hWsxKVXPCxkc5xtPkAvgPX0AEVpQwkMTISX46MGLrm4m3j2wz9S4T7
	WSG0wansWTw/yNlWUkXsOXDGJ6QPjz+yuxgbqslfjCjRP+KgaXHXZpanU2oqOopmcZ7D05OjDXN
	O6TSU3+gbUGHMCOs2I+wP8E/VyLogOfnZFMwt2PQQoTfUaaDrqabV1K4O8POdLaQFi+koKGJZoW
	0vRyPTq0pDZGMx86jnJskAFYlV6ZByoV5PNN06SSmXmZ+o3qefCrQB6meWrUpkCmEOroYdKjTk6
	25hbpGb7ElP1A+eOgjVsIffVnD9loClq0LNZwV8IX/ptduPJrRKZxH0iLlF3k50LvqseQJDmPs/
	7sSENlcx55Ws1usy4Bhgr/xVBh7wdbUf/LhTPpnd1Z3P54rSt+kCG9w8kdXHi39cr0fuW6gLBz9
	KRbE42tUE
X-Received: by 2002:a05:600c:a106:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bbeb8cf96dmr149629455e9.28.1796635505241;
        Mon, 07 Dec 2026 01:25:05 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/3] power: supply: battery: Allow separate charging
 limits vs. discharging
Date: Mon, 07 Dec 2026 13:24:44 +0400
Message-Id: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0JmbU0LyN/KexgWbRlkjEIzrURCu
 LsFL+Dyy/veeyt4ZEIPTbIC40yepjFCekrADnq8o6AuMqQyLZSStTA6BORFxJRjGvDlBB9iVvb
 2knc5ZjqD2HeMPX2O7Vv7Y/82D7RhH9yNgXyYeDnOZ7V7//zMSkih66LUpqtMJe21f5JzyOcRA
 7Tbtn0BLZ7/utYAAAA=
X-Change-ID: 20261109-battery-charge-temp-range-37fc54d4e3a3
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=alchark@flipper.net;
 h=from:subject:message-id; bh=NjrbpwAnEyIIdpm2PGgvXbbmGT5Ox3+ooubq1RLA39w=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVWeJNIudCXOcaPughFv+3R1NQfVN0qL3bN0ddBXi+
 Mymsep2TGRhEONisBRTZJn7bYntVCO+Wbs8PL7CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCcFsnMfwP61j00K9i4kWeybM2PZj8yuvP+iu5jsfXvPGaPz9z5nfVzwx/uH9lx+6
 rnCbYxJBUcrol0O3LRh6x88fkBSeWtqt076rkAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some batteries specify different operating temperature ranges when
charging vs. when discharging, e.g. charge at 0C to 45C, but discharge
at up to -20C to 60C. Current DT bindings and power supply core don't
allow that, so extend them with additional properties so that a separate
limit could be programmed for when a charger should cut voltage going into
the battery vs. when the system itself should shut down.

Additionally, allow the DT to specify voltage/current limits to be applied
when the battery is being charged in the "alert" band (either high or low
temperature, which often requires derating especially at the low end).

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v2:
- Rename charge-temp-range-celsius to charge-range-celsius (Rob)
- Rebase onto next-20261204
- Link to v1: https://patch.msgid.link/20261109-battery-charge-temp-range-v1-0-a967abd8b80c@flipper.net

---
Alexey Charkov (3):
      dt-bindings: power: supply: battery: Add a charging temperature range
      power: supply: core: Read the charging temperature range and alert settings
      power: supply: samsung-sdi-battery: Set the charging temperature range

 .../devicetree/bindings/power/supply/battery.yaml  | 44 +++++++++++++++++++++-
 drivers/power/supply/power_supply_core.c           | 16 ++++++++
 drivers/power/supply/samsung-sdi-battery.c         | 12 ++++++
 include/linux/power_supply.h                       | 16 ++++++--
 4 files changed, 82 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261109-battery-charge-temp-range-37fc54d4e3a3

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

