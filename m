Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363871;
	b=IEb1Z8r0XDtgsMcOUsSsATFPGoPiJ0071oZ9buEgR8FT5lX6+iyLZIhdgItIXGngPaRu
	 BGJGcjs9ukvPZyE7FU1KZ6B7Lbsad4IxcGfh/AHmNqnN/Xe+tKt5dIBM1ps8sBFeJm6CB
	 q8KvG+uG4QoI/WyjvtsSdPloMN1Dyy7ISQ+j4thFWo2x7xTNRZdSz1r21JUp4on2O21uK
	 8idpNBsAffQ570BUrDKlqDR5A/1DfgUPPp2AgRikrzgfB0fPTPpbGH/BoEE5qwf1pBU0Z
	 yirl2G9/sxiX6hU15ZLTk3JrZwWbTrPtLU3nekz6Kr8V2BB6+zCspqSFPMyNmePHGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
	b=fHhzE6dlOMEAVVFYvV+h9DOh2ndRC6dOnwupnvETPj22ZhUxhb2pb6yuYiUDtZiq7OT9
	 bl6iLfYgt6fJUI8is6Nx+FIsphABGY7ONH0eWoEusfxUEB6efyh8fVcp1JnoSFQ42uxNj
	 Y9q+RkswB852myIQ1qkzPuc2PM0mBVtudJ5S4APvRGwRb6HBUXRTuy/UPwWBK1++eRPuC
	 PFDIeg9ZT4usNuofgo/OXX2nFFn8C18vhRfka9s9G8TaKxJHWxWfkDQfts1vvDzrDKP5O
	 gL2PJ2d0chRCYe6b/rKStPrE5x8r/7Kh1+OjNXt7o0ZShYVeS+TFnAdw9zzeNA3d4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4BB60A2619
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4BB60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8668725e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363869; x=1797968669; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=g0Dnfo85oLD1LjOQlRXIbVc33a7VhtMpACpzK0uEiX9CbZhUWJz9KdT9YBOhHIoWiK
         37Z1jroL6Zd4kVhDfi5ZVPEOlfh7JM6cDSkcVOcutsDAx7xE0CE/tlEz4G3p1+PjPu7n
         XqHDafOxFJmCZ+/Vxa0vFKb6A0KJkqRtPHLLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363869; x=1797968669;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=PKNunec6y8fNPoqzk6/IAASNPYZCR/bAVlws6XAWJs40nw+MA88rDxvRCOndjBl2rp
         1vCBk3dyDe9SLmYe5mIvESHLan8/nGnsdGwSQPt08VxjaM67m+lKvfzhDNVek5ejLMRP
         ev5F6w4dDLawYsOFfbQPeJI82qCUVaR8R7i3L4lzcbbXVdKaGtWIHqS967SpmATMT8n4
         nJtDhYjQNNGfDQoFRewkN+hZlJLgPZkGPWOVuAiiqpOva3ezuwwBiud1Y/kt+Nc8Akra
         MTTvjlXxZRlEMjSrj2JGPLm1xKMha+1fWvBS0AQ6BJPm+O+4KjRL0qCOjaSc1VR/0dtg
         Opng==
X-Forwarded-Encrypted: i=1; AL+hErGc7bxoTSvo/6VxuC3SLXp48Ccux7Yr4sZeyIlrCWb5veIp4OSqFwo+ztRzP4oOqzo/t99deO0VQ3d/IEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Lg/NI7k/st5O/aOKgtDu9sX+EN+alJC5E9B9MUBYTXcMpLdX
	FYwuxJ0ASY44LAsuwM9+wbBoyp1CCJXa7R64jNKQ2cevQGOgoJPVNEVDJdnTf1bp3UE=
X-Gm-Gg: AZFdTZfd5lMbhH5VXAtRU0I021K8QY9zYlAYYOsC1qYF63eaxTwZzk6ZFBA82kmwEhl
	TlntV9gXa/bVPCbZj0GnSaTJaIR5ZDTd4d/veeWNHQAKWnp/acQQ2S7m2IytIBWdPlCh8pjUjUl
	YbvQN+kWuzSoG++9uHsN5gps4YD4FyrzBfXD7OFruMrBQad2wDf0ve06QUc9NGTnN+7rjuE+I0h
	xejBVAu9SMLZWbu28Gfop9PaMP5UF78uP1CSwlRKPgRDZK2pjR1HNafcypHSjWWVaMp/vgsVR3E
	l2erk78E7X+F/hnSZZJTOFanAkD+8rwZPhajhkIWixSJTK+sgP4vpFeKy705aQljOKIV/nOboIn
	IrTXa0N9a1AzC8USlrs63NLrcqPWOCQUwpGaAFlgblaa7PwFmhgcLphMaFOnHR93O65OotXOyrv
	NMMKHOKSKwHZTbcCHUESJvymDj1JqmvRdiZDyrvUl4YcyJ1kQFIWb02U+2Zn1hfVFNjMO0puvIR
	k6Eia/oLA/R04s6CWtYFMZdkijx6LCBC5PSSoULjHB0jN0grPDCHHyDq/jfN8Nfye4qho14YxvI
	VkJsSl3DZyhTz/6IQtHB/dy6b5jsNBDEF33bLxP5FNY09Q8dCMbKFV61Ua/pFs//O5CJfMDLF9I
	YsArKix66YWP+hlaxILk7r8dhCPYSec3+t/7JaERLO0VyTiCv1WFPz2UU/OmRh+VgNBzkMs8L3I
	ni61c7QldAou/oQFRjiJylVtPtAAlNX5dCXYzZomXhzOngRQAMFcNA0z3QwfdP/zXjrhAsUI7s2
	CI7gMhwYaRGBKj8Azwm74/Sj40mpiyS9oHMYL1rx9f6
X-Received: by 2002:a05:600c:8b5c:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd92d0cd6bmr4815735e9.7.1797363869253;
        Tue, 15 Dec 2026 11:44:29 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm511358f8f.28.2026.12.15.11.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:28 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:26 +0000
Message-ID: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 4/4] selftests: netconsole: check that targets get
 distinct console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Add a test which enables two targets whose names start with the same
seven characters, reads the console_name of each and checks that
/proc/consoles lists that console exactly once.

It fails with the first patch of this series reverted, when the
console is still called netcons_<target name>:

    # ./netcons_console_name.sh
    FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B_alpha 2 times

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh

diff --git a/tools/testing/selftests/drivers/net/netconsole/Makefile b/tools/testing/selftests/drivers/net/netconsole/Makefile
index c7972a40babf..0a689d75aed4 100644
--- a/tools/testing/selftests/drivers/net/netconsole/Makefile
+++ b/tools/testing/selftests/drivers/net/netconsole/Makefile
@@ -9,6 +9,7 @@ TEST_INCLUDES := \
 TEST_PROGS := \
 	netcons_basic.sh \
 	netcons_cmdline.sh \
+	netcons_console_name.sh \
 	netcons_fragmented_msg.sh \
 	netcons_overflow.sh \
 	netcons_resume.sh \
diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
new file mode 100755
index 000000000000..ce6bff4d5461
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+PREFIX=$(mktemp -u XXXXXXX)
+TARGETS=("${PREFIX}_alpha" "${PREFIX}_beta")
+
+function cleanup() {
+	local T
+
+	for T in "${TARGETS[@]}"
+	do
+		cleanup_netcons "${NETCONS_CONFIGFS}/${T}"
+	done
+	do_cleanup
+}
+
+modprobe netdevsim 2> /dev/null || true
+modprobe netconsole 2> /dev/null || true
+
+# Check for basic system dependency and exit if not found
+check_for_dependencies
+# Remove the namespace, interfaces and netconsole targets on exit
+trap cleanup EXIT
+# Create one namespace and two interfaces
+set_network
+
+for T in "${TARGETS[@]}"
+do
+	create_dynamic_target "extended" "${NETCONS_CONFIGFS}/${T}"
+done
+
+# /proc/consoles starts each line with the name and the index of a console
+for T in "${TARGETS[@]}"
+do
+	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")
+	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
+
+	if [ "${NR_CONSOLES}" -ne 1 ]
+	then
+		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
+			"${NR_CONSOLES} times" >&2
+		exit "${ksft_fail}"
+	fi
+done
+
+exit "${EXIT_STATUS}"
-- 
2.56.1

