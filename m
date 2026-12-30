Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633031;
	b=PFrdX+e7/MaPp4BgyyfZd2Syssp9Jyrg1rOT63SnfrafqzvIc2WyD/OWdspPx/O/Ap4N
	 e4gO6aiZNeCgV5bG41iaESyfIk9DSyLrwlJHPapg9OwQIdebA8Yj60wMf3GcD2j5U/G5F
	 yxoxK03rZGMXDobFSpinja38UhuIFGxbrqRQmYvByJCTRu3cd7wiLVRENzuxq++QvK5n4
	 hgXSD6PC5AwVCgWOcDkfaDmNME+cQHWrZtoK1D0vRbbQwo1smOx3ulCwiMN1OA2mmez4Y
	 dmjkmLig7DQ03Xe8V2GqFGF8K19GKhpacEKMns+ITVJyeEUCLmskGHPNiiuIn7cus0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633031;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-JNJ;
	bh=Y98TICtCHbnU0/cD3J4gVI1yQlEI/8t7ZJseVe/3ZzY=;
	b=C9ecdWjDGyBBT7//pVhb69ESqh98N6T4JA2jt9V+RohQ1d581nQ8wosnEVJnE3uQKRbI
	 pY8FWptq1A8pm7zpPJ6+AcRTSagCG2PXHW0VwSyORx/6ZRVDjq7ptXlYS+5o0pdFbkrE5
	 k3OOLz3hwp2QyrW3T7l3M/JOPuMCH1qFX6dtPuHjijuRk5eJn8ZF3vmhH9FyfWj7j4frF
	 P+luvA4+xIsgzK9zfHtQRLnhKAmJ41SElyPdXocT8aKtbfMqXFqpThWuI+F4Y+agEVX0p
	 KkD96J4OwzDrLNiLz4IJzZ0w0+3s/eKnHzcC/v7qBEIRwAQMJKEQKXJotiv3vgeAb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=W2sIv+7W;
	arc=none smtp.remote-ip=57.103.79.83
Received: from outbound.st.icloud.com (st-2005l-snip4-11.eps.apple.com [57.103.79.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788C0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=W2sIv+7W
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPS id 9D8AB18001DA;
	Wed, 30 Dec 2026 12:17:09 +0000 (UTC)
X-ICL-RepId: 01a2c6e1-ffc3-7bf0-8eab-b70d964a0a55
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798633030; x=1830169030; bh=Y98TICtCHbnU0/cD3J4gVI1yQlEI/8t7ZJseVe/3ZzY=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=W2sIv+7Wb+4Mx62QCwN49CKWGuNbMYHjYj4coU1HGa94SwIMFzUUJVcAdz4j54wLVWEdHaxMI4jviQE6mFCVzr0236GEpoxMsyZcGQuDRqdQ6BSUbVYPQybse7HIKz0tciNdi7RtYk3IpBh39u4dmtuHAv/Edz1TW+ZiIYTtpjLN+fb34orsQE/+jEs8LH4RooBgwd1hS8DKAJ6iLhajBxzMbFRwXaOeglkK9jcBpXxCREc+lr5An6tjWk+/fbs8CzhWIJJz3X/tNQsH/hXWhlY0HZff4kEnbeaEBfkt8Mqv9he95ZuTLD6BE6zAkNrMcLGJMwYu488a3mSlpAALug==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPSA id D26B118000BE;
	Wed, 30 Dec 2026 12:17:06 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-bioscfg: Accept plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 17:46:54 +0530
Message-ID: <20261230121654.3753-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NiBTYWx0ZWRfXya2GfOHP7lov
 bSuqnNutjSJZp6RcR2nNp2ZSZ4G3H2wmYU5SpZduN1YnY9a9kghgHU5okNXQ3j4M3ogt0iwBBiE
 ap/1FOXRXxXJ2Tu4ROJtkyhDX4L6jAM=
X-Proofpoint-ORIG-GUID: lMtKlWlDvbJkB0rCkeyhVqbjpibwxank
X-Proofpoint-GUID: lMtKlWlDvbJkB0rCkeyhVqbjpibwxank
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NiBTYWx0ZWRfX+4vUwb/I3lHj
 5J+o93HSIaa2L6yVOi6QMnCGLrnLCHZn2XRtK/TdQGfHHtp/nZFbAleJSmWDY1sXP9+pA2xv9iv
 Yu/d6Znd9K+TLYqAorANSIlyIaaB0uO2OQ9/btB6rkgH2UdcUAzBki5IQOUuSRMZRzehAkT3dam
 qvEWwhUjXR6wUQpfZ45+uLdzMXJUSd+udJkxb09/pRtvQhPvjSj98mW6s9kPif24Cq8jOMaByvZ
 9aUnPFHmBXaAYmj++DbYRaZ+XyZaQb4cDImTMzZMmaE4egFss8MTsUcGr9HcxzootysVJPYgC7H
 bBPvwoaL3Qku3v7PUtjctdYa9mRNRY4jsyh3ozi94TXZTvwIeSOczbp5ajv7dA=
X-Authority-Info-Out: v=2.4 cv=SN/Xx+vH c=1 sm=1 tr=0 ts=6b34f645
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=SUtkaYZUAAAA:8 a=btQXqX7ZG7Cj8_JvlXwA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABuYseMHmBINBHz/lbcjDrAnoJ+ZBgMojgLZ7NFXkhTJGUEvPdNLr91byCyEhcNT
 HAAK/ACX/DvmzMMJe9nBxm/l5QbtM+H90ff4XX6lJX4G9aXdheXS1iYZBWGXQ4kQQm5wKe
 fv3sPuvXzBG7AHH5tZnRwuTwsg+/8MPjvzcOOpYHCkAQFivUuMzyaXd27hHo6wagbnWk3Z
 U9i/2l7+ncQNeIyj9++ZBAsHMI0OVSuJZ76q3yCHCwooGzqXqtwFp1LywSK55f3gKmLVKP
 0ZKr49r69W7iqfGO2MbjL0bwQTVCzqadx/N2yq881+Nt3qX5EtZO3NdPq7YGR0DLyggzCC
 8yrz32jhxRxbqf6iyX0Bq2zFSjgOc46v4qwpa6xTp2LBiZ4FwOvodh03ix/aXH+UUcFOmv
 ihkYK7sau+hYPlZDBJsqBoqNaRRU9dYLDyFJDyyfiXdJZwgjQWPs/27+zTXUOYrEg35fgb
 Hxb8tvyhQzc3zHLTzothZZAH1CmINRxQzkZrbsJebaJntsCN/7GUFiB2N5OifHEJcD8K8M
 r4782A/Vn5bw0p6TdN909Q479P9h8bqmSrhtNQQupkVWB8A/JjbqEuBWMRLz+Li2wl9ul5
 KhL5HOp616zXoBqdSSEZSgQwK8s5YzCw77eilBqoB8U0I91NTxC5VYlcgqjc5ywm3/l1uX
 EyPMM/RcM8wunxuohiADkLAz9jLnpvVR94pO+SvFmQU8/qDF3PmEw0Fq2lvUsWoStFbLOl
 G+CcbVq9Ubml5FXluF41eoiXLtVJZ+bhL8/syVSQ5zHRYqyPOkKWyGX3m2gI8ND1o0Cn8z
 kaexzHE4Xz9BJI303jZgn9TC1+0TNbupdSdyO1P1HZU1u7pN+EHm/s10yP5g1cRHouZiMw
 UbQeAAdH1uKGH/wUB2Be5IeHMEf8ieg734sPsnNz+L3tvMjNx8LvQbZ4x287Kk5SurJpde
 jRBaGF+RnKtSV2vGBZ15syrNuHgyeu13dbUCTj0hRALiqg+3rhKWLlbDHk0jVZijeQ/DJk
 36UsZzalt/VpAdXSG0s98abWQY4PSMBmfVLSzIpqSr1pnkrMyEhN1drGjvLKbjl8t9aBri
 6lmsHx/Zwl4VZUEcPbWmaElSkEQKbe9ESBcdCkcWGYdrLCJeCcp5o1WvsPSTvM8QY1q1hr
 mr71GNs6Dokp1yyigjYHLLKK/+VJobf/QLNyjJQrAgLfwSsdvooWi5v+G7qchWwk613WZ5
 zqWvwCTRd/sOePq0AlCMLdUDIRI=

The HP BIOS WMI packages on the OmniBook X Flip 14-fm0 (8D9F, BIOS F.30)
contain some plain ACPI strings where the driver expects space-separated
"0xNN" hex tokens:

  - enum packages return the path as "System Configuration" and the
    prerequisites entry as " ";
  - the password package returns "Setup Password" as the attribute name.

hp_convert_hexstr_to_str() fails with -EFAULT on these strings, so the
generic attribute init skips the password object (breaking writes) and
the enum parser aborts before current_value/possible_values.

Decode hex-token data when present, otherwise copy the plain string
unchanged, and accept zero-length strings (used for unused enum possible
value slots once ACPICA supports zero-length CreateField). Make the enum
and password parsers skip unparseable or mismatched elements instead of
aborting the whole package, matching the other attribute parsers.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30) with the
zero-length CreateField workaround applied: all 32 enum attributes and
20 string attributes enumerate, Battery Health Manager reads and
writes, and the Setup Password authentication object is created.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 42 ++++++++++++++++++-
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 14 +++++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  7 ++--
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..01c1ea3 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -15,6 +15,7 @@
 #include <linux/string_helpers.h>
 #include <linux/wmi.h>
 #include "bioscfg.h"
+#include <linux/ctype.h>
 #include <linux/nls.h>
 #include <linux/errno.h>
 
@@ -399,6 +400,20 @@ static int hp_alloc_attributes_data(int attr_type)
 	}
 }
 
+/**
+ * hp_convert_hexstr_to_str() - Convert an ACPI package string to plain text
+ *
+ * @input: ACPI string contents
+ * @input_len: Length of @input
+ * @str: Allocated plain-text result
+ * @len: Length of @str
+ *
+ * HP BIOS packages commonly encode binary data as space-separated "0xNN"
+ * tokens (the ACPI ToString() format), but some elements (such as paths,
+ * prerequisites, and password names) are plain ACPI strings. Unused
+ * enumeration slots may also be empty strings. Decode the hex-token form
+ * when present and otherwise copy the string as-is.
+ */
 int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
 {
 	int ret = 0;
@@ -408,12 +423,17 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
 	long  ch;
 	int i;
 
-	if (input_len <= 0 || !input || !str || !len)
+	if (!input || !str || !len)
 		return -EINVAL;
 
 	*len = 0;
 	*str = NULL;
 
+	if (!input_len) {
+		*str = kstrdup("", GFP_KERNEL);
+		return *str ? 0 : -ENOMEM;
+	}
+
 	new_str = kzalloc(2 * DIV_ROUND_UP(input_len, 5) + 1, GFP_KERNEL);
 	if (!new_str)
 		return -ENOMEM;
@@ -448,7 +468,25 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
 		else
 			ret = -ENOMEM;
 	} else {
-		ret = -EFAULT;
+		kfree(new_str);
+		new_str = NULL;
+
+		/*
+		 * A string that starts with a hex token but fails to decode is
+		 * malformed hex-token data; anything else is a plain ACPI
+		 * string.
+		 */
+		if (input_len >= 4 && input[0] == '0' &&
+		    (input[1] == 'x' || input[1] == 'X') &&
+		    isxdigit(input[2]) && isxdigit(input[3])) {
+			ret = -EFAULT;
+		} else {
+			*str = kmemdup_nul(input, input_len, GFP_KERNEL);
+			if (*str)
+				*len = input_len;
+			else
+				ret = -ENOMEM;
+		}
 	}
 
 	if (ret)
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index cc18cd7..ac944c1 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -148,8 +148,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
 							       enum_obj[elem].string.length,
 							       &str_value, &value_len);
-				if (ret)
-					return -EINVAL;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -223,8 +226,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 							       enum_obj[elem + pos_values].string.length,
 							       &str_value, &value_len);
 
-				if (ret)
-					return -EINVAL;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
 
 				/*
 				 * ignore strings when possible values size
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8..7110c8b 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -262,10 +262,11 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 
 		/* Check that both expected and read object type match */
 		if (expected_password_types[eloc] != password_obj[elem].type) {
-			pr_err("Error expected type %d for elem %d, but got type %d instead\n",
-			       expected_password_types[eloc], elem, password_obj[elem].type);
+			pr_warn("Unexpected element type at elem %d: expected %d, got %d, skipping\n",
+				elem, expected_password_types[eloc], password_obj[elem].type);
 			kfree(str_value);
-			return -EIO;
+			str_value = NULL;
+			continue;
 		}
 
 		/* Assign appropriate element value to corresponding field*/
-- 
2.56.1

