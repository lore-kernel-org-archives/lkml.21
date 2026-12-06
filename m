Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595462;
	b=eHdOGySX9DNrKAoh8rRyhCDn7KfNZ1n55t9hzym7ttfE4PDBhW5JE7fYZdox12Bm353b
	 yyyoGz71YlXViELYmAsG4SksdC3GOK3dT7ACi7LzqrUHyfbp9jTJPkADcIX7ng0EHjOT/
	 q777OT94cUHVP+pJd+jKIfS3eDCUAxyxCSFvAn/H1Lxq5q2R57+WIrXyOvhCQ1u7oATiC
	 qBpUTj3oH5oI9WqQPIJ2JqP3a9CIfn9H0SBW3Jp2mowQvjzBLMQRqglSU/d3SZyFPd7Ng
	 MT9HIwZ+/55JLJgGfHPgZ3/eMTzOfrP176tF24P0oHR/v7BV+p5zy9HjuuDDnx5D9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=bThYvil7AMOzBwJ5oiPHOZbx5+sIvZDOojCj0Wf4i0dSiBmSRmV7HMR/vZsY1nlJSAoD
	 gMpTni4L4b3QGJFspXe7VKLcpvaC9cQwLvtaNZQNoB4H1Rpj0VSisNwo87sfQfhHnJXlH
	 whZ3c3pkCFcz3cvNvoYlbgEJkbIsLLF2hLmh1qghdDtVg4xq72ZQk/v0Hn7JP0GRQ+oJK
	 bXQI3iCpekfVtjXId/SaWyyL3KlzM2KQjmYpmu4HGn4dCp160IxmaCBPkTfnzDpzll9G8
	 KaS1nxmMAcKBy3Anlu1ljuJOyecMmKrvNzei9cXAgHsDWZLWseCHweoUobZheilnqAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031B1606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031B1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so23423577b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595461; x=1797200261; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=TPcB8ExwBEKLm1dkFwIHVXb3sS/6Uv+HqxAAN3kJxUFwWqm84B32YL1ebsgT8uAR35
         aPJ54OZ6feNyrmfE4cpBlT1CMEIOtPOU3O+IjgsX9XsrtWJCsYIYFnYhBMQlVV/QwIy5
         0HrBGBTb/SDq1q2ufFUQfM8FxJ/OS79RltwyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595461; x=1797200261;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=oMsDgzjIRY4F/Y+Cv3e1lTGKcy0wqNK0ksgkbhXdJAvGqqnW2NwsOzsCIuhXGSJQ/g
         r+X7igD6iPOIRnUJ1nGvY26rYN9rsXK91vLycSwkcz4b2oYZ7165h3beMuFo2SnJK9gz
         5ObdUtkzPnIQej5FoVxjrJ9ns5XbhHBWBzZoVLnmJLmghNa7sVxmSjwdjyoajGz7O92g
         JwHWyD9NyGmd3DMFHm7zdrG4RD06RbYJztrsvDhpz0zG8xmbloeNL85nu6PHN/UiLrjs
         NcLr8SnRSFc0u95bD22a3WCnwKA87BoAU4TncuX3DI4hXBhgjklNXIBBvBkSrQizZT3g
         O+DQ==
X-Forwarded-Encrypted: i=1; AL+hErGZweSkw8nNnGfGRi7V/ExTYtW3QwtDIbyZ3T7cYnGOip16oVxon7uYN2oCMRYrLxiMVzzRwVh8IaRVHQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9tQuUq0IOGKfGwUMhWbK4YozdJClDQn4jMYwohAjCdNYso1Lh
	nvNLrpQvA/YXkJWmoh6lKagjSBo7blBkDF1NznG/8MQ7qX1p7AEW2+4/X4kB5fIvwBA=
X-Gm-Gg: AZFdTZfEYXcJuHRG6OFsGVjxph5Vw34eIyuX4CRgkCYae59QjB3XLWO5gj6BshkSTs0
	yvK0AOvkff9X/G8EK4HdrMHRJWbmH4r8NgLzbghJ+4coEyMvK3jgD1ILtqRH3F3EqTp2mtuNU/V
	hwyUHGWEVf1YQH6Xhkp41OIBtl5p7tXz+XdI157lJHCzMgFR6ENQJXPN85VEMSvqRytgTZl1pxI
	PdcFkkHR0FyTxC00ejQv3mDevqwC3U4opwQGuGNnGEXchGvR896TvonO6Y/Stu6QkHnaJZo+Lj2
	2LN9d9N9Sxf34DXCGykSfdjMIphTWB0puVdra115PtJIrI/Q/9u/XbHP7RHOnCT/IZTJ35RqbX7
	cJrbpIcyUYVnOM+m6+sV2hYt3gkvkjO9yXO/a1awNbT5sE/xmD0SCSZ5xwAFrBOQggaD6ZfLP6q
	QL6ZodEU7mWba/8RyvuIWBraE0KcetGuBGKVXi0t4GJnJ5MyYcgB0m+Yi086wGHQKhBEcu268p0
	zAC7CJLJjssiqfu3/6ZlGErxDzeAHhAInvrShwcLEl6EIWoRm0HIZoArSLPsmYaP42lF3u8YTV2
	YW0/D36SI/rKJ708CEpt6NhUxnxqbqxIhcKLoZpahT0oL632cnQixtup2IbiWrduaAasEHqUbTg
	rJDEx3Io0s5pwt0rFYJYSAyciTQJmluSfHEyBKyOIJU89UI51ZSH12y1p9Ep7wm072MpLxZE7QZ
	cbj9tibV11SyyopgLjzKX5o65Fxr4PPrG9rk8rcup8SAbEmaYOubYGytXNN5sFnEW/fM0raOnJR
	iLx12aug6J5Pin0w35xIZup
X-Received: by 2002:a05:690c:60c6:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b660e0243cmr37841867b3.66.1796595461071;
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm37586217b3.2.2026.12.06.14.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:40 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:38 -0800
Message-ID: <aca9de370a5c969e04b17d89eea5e51dd0cae0ee.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests: netconsole: check that targets get distinct
 console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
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

Add a test which creates two targets whose names start with the same
seven characters, so that netcons_<target name> is cut to the same
console name for both, and checks that /proc/consoles lists a
different console for each of them.

It fails without the previous patch:

    # ./netcons_console_name.sh
    FAIL: targets 9gqXFYF_alpha 9gqXFYF_beta share a console name in /proc/consoles:
    netcons_9gqXFYF0
    netcons_9gqXFYF0

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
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
index 000000000000..28a3f17f560d
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,70 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# This test creates two netconsole targets whose names start with the same
+# seven characters. The console of a target is called netcons_<target name>,
+# cut to the 15 characters that fit in the name of a console, so the consoles
+# of these two targets get the same name and only the index that follows it
+# can tell them apart.
+#
+# The test checks that /proc/consoles lists a different console for each of
+# the two targets.
+#
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+# The seven characters that both target names start with
+PREFIX=$(mktemp -u XXXXXXX)
+CONSOLE="netcons_${PREFIX}"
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
+NAMES=$(awk -v con="${CONSOLE}" 'index($1, con) == 1 { print $1 }' \
+	/proc/consoles)
+NR_CONSOLES=$(echo "${NAMES}" | grep -c . || true)
+NR_NAMES=$(echo "${NAMES}" | sort -u | grep -c . || true)
+
+if [ "${NR_CONSOLES}" -ne "${#TARGETS[@]}" ]
+then
+	echo "FAIL: found ${NR_CONSOLES} consoles called ${CONSOLE}<index>, not ${#TARGETS[@]}" >&2
+	exit "${ksft_fail}"
+fi
+
+if [ "${NR_NAMES}" -ne "${NR_CONSOLES}" ]
+then
+	echo "FAIL: targets ${TARGETS[*]} share a console name in /proc/consoles:" >&2
+	echo "${NAMES}" >&2
+	exit "${ksft_fail}"
+fi
+
+exit "${ksft_pass}"
-- 
2.56.1

