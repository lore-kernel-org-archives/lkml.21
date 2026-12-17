Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526373;
	b=2ZI7NSKETmI+BHuGT3fa3LYqUMlCvbeUygU5pFkS1hxYsffxXMxSJjq4H6iype+nPozz
	 AaNn1ji0Y7dr16kSKbDqNXXf/buVVC/xdyFgFGi7XpoVynkxjtFxHjkk6ZYxeVn2pId1J
	 jnEn38DtPD3CxkhCV/V9SSl14e58R0jAherd0/FlEC/c4O6tYZvmJfoUIS2qUfRCsSWaV
	 xexXDFhYB6CqJtxO34f4vOy7xz521kaSjsZKnCb7L/Ub9DVCsHazjUTLTvJVq+eDXDxhR
	 cMrB41oxMrwwv5Z6EtDQKAaBcvT3h4HB6ICebTcwLXMpyn0W/hrtvFDWAknzmxFDzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
	b=Bq1AmVMr+8w3lAB8pw0NhAnkJCGWOaL9p7/gJPcB4cv4ihPI13xvnXzE3uoZVl5+MGnU
	 2GJMD9dljXEziizIvlvSjGZV1te0ABnlwtcOFv1ebJYTh7Z8a8MPec4sxCWWTUic+SeUH
	 Ta5ZJMBuLRPt2c0plfOJ0n0diML10lr/JNdqiB4YaO3SBTGOcAIyM89Kk422PQXyuOkX/
	 aupHdyEhaFOvE4uXNjWrSSBj6+pPuZJ9J2yAiUqwCrmv0VZwAQukwfllyjQy/xmcrxMed
	 +5M7NEyv2d5mBqbHyb6jvRlCpHNaEw/OIdjCZDp3zCsa6jKsTDqGO8vRHrupINxNNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEExdEBG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10890606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10890606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEExdEBG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so1609467eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526372; x=1798131172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=IEExdEBGvTr7Q3GZQbywE/0CzSaUW7vAxplXoHw17s4fZStMt9WK5idgH+XZUSZA6O
         fubPbjme1fhalDVtGsXRLykehA8RQPEeFb49iQO43V30lw/BhQ+IUWhe9b5Fat9bWIlJ
         PLrFVWmUfW4heOA+1WiY1fHCEvb30GSpYX5+Nos13qoHC+fNaVieh3FGk2HYJIuuZCcs
         89hL3/cPPQlktgR8m7NsYfOFHZ/2Xbr3C33VWRNvutz5acG9rDcTeADaJclvfWejhTgN
         m810emDujHo01fn83lFCfvXO1XGrSCqj0qWd7KK1D10jC8Qw7FN/cCuYB7cSPpPBpGCp
         1G1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526372; x=1798131172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=jZYguXA/U91vHx0uGmvlr9XfZcij7bYSMdPMy5eacTUdFu5+s/S7IYLb1XRFqNgQo3
         CnsWQ8GgvC/jfnjwyUyqbDQwTBZ1ye7iJ2bYSh5tuzXxIR5PDvdR+sLu9YEgorI+eV1C
         nQY3hrEH1fiWa+zuHtP1q1aGfA19S94unOuJduSbJ0jtrJ61LwdMRKBZcHhKvvy/xLf5
         5Pf4yabI+CebbHN5Fr/Rmmu+VG83QdaRUWJMMvA300xkHufPl6h3bu0d7Zvob64JrkWC
         kmY/Ri2+lewKXUGTOXLiNyH4odzvOtmG/BuLXlbpcbXLtIa6PGIr+aCJ7PCCMdM2Tvmz
         uwsQ==
X-Forwarded-Encrypted: i=1; AL+hErF2ZbxNbDXbhEvrK3pLlVW7Nck9Ac6AFXwLsRK2ClH418Dgl4kK8kTBdFUk5epNu68ZIpZdJgv5CDiF3EY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9bj0lxhNSzx/GIcQcOTy+DIMZynbEsUU07ondgjSUcttOifLY
	VQlA6GLah3jrPLHul4tRqFev8DZQHA0lg+FCfcPuqvtiSxDpj6lnySSg
X-Gm-Gg: AZFdTZcl1jRrPLC/rI+0TM0nKXRIF7OPoxk7aJshjaEqi7ZiI0dxG+bwIyn7a0eVXHn
	2XpzL2zea2ACjBaneptL7mtkUSYCmy0UaXc269J2lY0BDeHEFuiYFllHUMhRCJBvLmysK7M5h97
	oh9fzciEObpTTcthJeE6mZYDR4Wseaic0ryHGNpn2hs/saSNnP1rBvv3qVR55LHpEONnwGMHVPN
	XskG4VyZJ5g9rZRWXGZkobMhdACfYaT9lh3BWN9TTKE3IWv4ueRAZa7WQJvWhjgDEfLIdsQIDT0
	HgmQpCXkpekwADrvmrvyeHx51lHpwbbRLqswGmrFvdiAf6tKQVqz6uUCL+bt3MKdRZObzLhjSHZ
	LQqMSKoBEkcRrNz7NVQOb3lv+LEGdZSLOox8Eg19fkDxgNjWN3wiu9xY6x7i+VLp7rZIQZGVWTZ
	dS7bPP5xnP/GIQv9RRBG9IsRpWn5b8GybA28ZxXuC8O4JILMZCIEEyfpYONvVdW+r4JxhIk0Jdu
	/Ma3MhiPEvzfj9MsJEdSpepAVaNU/82tsOkWlQIRZeVyCDCzqPpKtq9BZ8clF7Ua7tK/gZYNWyU
	Ex0E919y0784rv+n5mmKe9fE0Wx9UBQWgRuIJAIkZzhlkgHEq6eqlnY1gF3z72T3CrzvruBOcxq
	GXw90+Lrq8zGTJ9kAxZd3dQ==
X-Received: by 2002:a05:693c:a795:20b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38a725f689amr2186801eec.5.1797526371939;
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu Information Technology
Date: Thu, 17 Dec 2026 16:52:42 +0000
Message-ID: <20261217165244.2284702-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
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

Gedu Information Technology (Shanghai) Ltd. (https://www.nanocode.cn)
makes the YourLand CodeBook, a laptop built around the Rockchip RK3588.
The prefix follows its website, as YourLand is a brand name.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- nanocode (the website) for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland, a brand (Conor)

 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..8d3adc1dce 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1176,6 +1176,8 @@ patternProperties:
     description: Macronix International Co., Ltd.
   "^myir,.*":
     description: MYIR Tech Limited
+  "^nanocode,.*":
+    description: Gedu Information Technology (Shanghai) Ltd.
   "^national,.*":
     description: National Semiconductor
   "^neardi,.*":
-- 
2.47.3

