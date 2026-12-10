Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918226;
	b=NTjQA9KJVRfTVhMToQ1JG+o1PWp9UxXZRAj5qBbFoGLEsjqau/5tULN6VoYlKHyvksAg
	 SX+QZCVeYU/n6xTjdAdul2PGZR+WL2XwlkurosSCt8t7gB9XxzEhOK9ueX+AGeDhfNXc8
	 SXV1pH0IXW4jNVkl7A/4OXgMzb2l+rQu9qcs4qWh5gHvx5oxIduovsSfRoHt4kClezyrW
	 xf8o80HMf1UbGFdYwv2ehApufS5iy+7LCGxY/WQ+GO22XLNjGGgDnK6SdZYxJoX6oOn0e
	 jASAUonSnlBOefC4zfqozCp1nV5wFEagynUtgQ6WEAFaW/Ngj4g48v04RJPKBFLmREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918226;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=H/G9Dh0mcmHUmB+lMPUKePWVQGalVjqopFxHxtcxOog=;
	b=FHb0POB8lHLZXm4liwo8V4zI6DOepNMVspF2ESBMBS/ifbJOUdJSOAyBdVeY9riUz8fo
	 oju9+k3hEaL1fmA8g6ueldIU+4Xn4LuVbU8yQDdcYIibQRMWXUDP5FiswkHl9xK+4V/jv
	 HWfoHYIbQqsUZx8ytFsk1p18jKu04GoeXD3Gt3RPU2povjoLnuKkDvpukY3KBQ0zxxo3W
	 dchgqaLZ+xVYKrqwJDnE8jkmHYqZHclUhX/cWLuZfUg26hj3AG3hTpngejeZI/qKm5tXQ
	 9lql8IfkbF37zxva3WOsgteiEfa/AR7+LmdZ13bMCAzaRgRe1Y0cDqRWnUrmiuzpzKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bMQTNjIB;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CE0606A31D;
	Thu, 10 Dec 2026 15:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bMQTNjIB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6EA541A1A18;
	Thu, 10 Dec 2026 15:57:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4028660861;
	Thu, 10 Dec 2026 15:57:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 55B9511ED130A;
	Thu, 10 Dec 2026 16:56:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796918217; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=H/G9Dh0mcmHUmB+lMPUKePWVQGalVjqopFxHxtcxOog=;
	b=bMQTNjIBKvZ237DdJoNlafG9cKveUlTGSZ+5fJgGaa/Z1Ka1x2WCi54Ltvv3SL91c5/MAY
	WGt4OVF3omQiHQ85FVIYA46RaQc0C/Fg6xKd22UdSt91AM4dMdjv4ZFyIAAsNREk1UedrM
	86be/4M9Ex2+VMMlE4DE24A4nzNfNB4+9d10aqB0WWipGo40U3R0AcBkO2k3hOUcQSjBhX
	/uzi8AJI7xhIKwa/PzeTb4OlYDTMPqFyNTeZUDpZqLmYnmkSNQdAwWVSVWerRJYsAT7ksk
	u1bTrA2JKxRGHIO2TbDKq1VCz8OXeR9IwaqJCR0p49NjKp0XmRS49hW1NEjF0w==
From: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	davem@davemloft.net,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	thomas.petazzoni@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 1/2] selftests: drv-net: Move the link helpers to the hw library
Date: Thu, 10 Dec 2026 16:56:28 +0100
Message-ID: <20261210155631.149671-2-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

The EEE selftest reuse quite a lot of the ethtool link management
helpers written for the pause test, some of them being non-trivial (the
LP detection for example). Factor them out.

Signed-off-by: Maxime Chevallier (Netdev Foundation) <maxime.chevallier@bootlin.com>
---
 .../drivers/net/hw/lib/py/__init__.py         |  10 +-
 .../selftests/drivers/net/hw/lib/py/link.py   | 143 ++++++++++++++++++
 .../testing/selftests/drivers/net/hw/pause.py | 127 +---------------
 3 files changed, 156 insertions(+), 124 deletions(-)
 create mode 100644 tools/testing/selftests/drivers/net/hw/lib/py/link.py

diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
index 4077f5f1a1be..3b8698854e42 100644
--- a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
@@ -34,6 +34,10 @@ try:
     from drivers.net.lib.py import set_ethtool_feat
     from drivers.net.lib.py import GenerateTraffic, Remote, Iperf3Runner
     from drivers.net.lib.py import NetDrvEnv, NetDrvEpEnv, NetDrvContEnv
+    from .link import controllable_lp, ethtool_ret, forced_link_settings, \
+        onoff, peer_carrier_changes, require_controllable_lp, \
+        require_link_autoneg, wait_for_aneg, wait_for_link, \
+        wait_for_peer_link_change
 
     __all__ = ["NetNS", "NetNSEnter", "NetdevSimDev", "UserNetNS",
                "EthtoolFamily", "NetdevFamily", "NetshaperFamily",
@@ -50,7 +54,11 @@ try:
                "ksft_ne", "ksft_not_in", "ksft_raises", "ksft_true", "ksft_gt",
                "ksft_not_none", "ksft_not_none",
                "NetDrvEnv", "NetDrvEpEnv", "NetDrvContEnv", "GenerateTraffic",
-               "Remote", "Iperf3Runner", "set_ethtool_feat"]
+               "Remote", "Iperf3Runner", "set_ethtool_feat",
+               "controllable_lp", "ethtool_ret", "forced_link_settings",
+               "onoff", "peer_carrier_changes", "require_controllable_lp",
+               "require_link_autoneg", "wait_for_aneg", "wait_for_link",
+               "wait_for_peer_link_change"]
 except ModuleNotFoundError as e:
     print("Failed importing `net` library from kernel sources")
     print(str(e))
diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/link.py b/tools/testing/selftests/drivers/net/hw/lib/py/link.py
new file mode 100644
index 000000000000..367d5f520dab
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/link.py
@@ -0,0 +1,143 @@
+# SPDX-License-Identifier: GPL-2.0
+
+"""
+Link and ethtool helpers for tests that reconfigure the link.
+"""
+
+import errno
+import json
+import os
+import time
+
+from net.lib.py import KsftSkipEx
+from net.lib.py import cmd, ethtool, wait_file
+
+def onoff(val):
+    """ Convert a bool to on/off """
+    return "on" if val else "off"
+
+_strerrors = {os.strerror(e): e for e in errno.errorcode}
+
+def ethtool_ret(command, is_get=True, host=None):
+    """ Execute an ethtool command, returns the return code and JSON content
+
+    :param command: the ethtool arguments
+    :param is_get: Is the command a get or a set. Get commands return the loaded
+                   JSON attributes
+    :param host: The host on which to run the command on. None means local host.
+    """
+    json_flag = "--json" if is_get else ""
+    cmd_res = cmd(f"ethtool {json_flag} {command}", host=host, fail=False)
+
+    if cmd_res.ret != 0:
+        # ethtool returns 1 upon error, not the netlink errcode. Try to get it
+        # by parsing the stderr output, which looks like :
+        # "netlink error: Operation not supported"
+        for line in cmd_res.stderr.splitlines():
+            err = _strerrors.get(line.rsplit(": ", 1)[-1].strip())
+            if err:
+                return err, None
+        return cmd_res.ret, None
+
+    # Not a get operation, we don't have any JSON output to parse
+    if not is_get:
+        return 0, None
+
+    return 0, json.loads(cmd_res.stdout)[0]
+
+def wait_for_link(cfg, timeout=15):
+    """ Wait for the link to come up """
+
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=timeout)
+
+def wait_for_aneg(cfg, link_drop=False, timeout=15):
+    """ Wait for a renegotiation to complete
+
+    :param link_drop: Set to true if the link HAS to flap.
+    """
+    try:
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "0",
+                  deadline=timeout if link_drop else 2)
+    except TimeoutError:
+        if link_drop:
+            raise
+
+    wait_for_link(cfg, timeout)
+
+def peer_carrier_changes(cfg):
+    """ Return the number of link state changes seen by the remote """
+    return int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
+                   host=cfg.remote).stdout)
+
+def wait_for_peer_link_change(cfg, before, timeout=5):
+    """ Wait for the remote to see its link change
+
+    :param before: The remote's carrier_changes before the change was triggered
+    :returns: True if the remote saw the link change
+    """
+    link_changed = False
+    end = time.monotonic() + timeout
+    while not link_changed and time.monotonic() < end:
+        time.sleep(0.1)
+        link_changed = peer_carrier_changes(cfg) > before
+
+    return link_changed
+
+def controllable_lp(cfg):
+    """ Whether the remote interface is the link partner of the local one.
+
+    For low level ethtool tests, we need to have the remote directly connected
+    to the local host (i.e. not through a switch).
+
+    This is tested by taking triggering a link renegotiation and checking the
+    carrier_changes counter on the partner.
+
+    :returns: True if the remote is our link partner
+    """
+    controllable = getattr(cfg, "lp_controllable", None)
+    if controllable is not None:
+        return controllable
+
+    before = peer_carrier_changes(cfg)
+
+    ret, _ = ethtool_ret(f"-r {cfg.ifname}", is_get=False)
+    if ret != 0:
+        raise KsftSkipEx(f"ethtool -r {cfg.ifname} failed: {errno.errorcode.get(ret, ret)}")
+
+    wait_for_aneg(cfg, link_drop=True)
+
+    cfg.lp_controllable = wait_for_peer_link_change(cfg, before)
+    return cfg.lp_controllable
+
+def require_controllable_lp(cfg):
+    """ Skip if the remote isn't directly controllable, e.g. accessed through
+        a switch
+    """
+    if not controllable_lp(cfg):
+        raise KsftSkipEx(f"{cfg.remote_ifname} is not directly connected to {cfg.ifname}")
+
+def require_link_autoneg(cfg):
+    """ Skip if local or remote device don't support link aneg """
+    # Does local device support link aneg
+    if not ethtool(f"{cfg.ifname}", json=True)[0]["supports-auto-negotiation"]:
+        raise KsftSkipEx(f"{cfg.ifname} doesn't support link autoneg")
+
+    # Does remote device support link aneg
+    if not ethtool(f"{cfg.remote_ifname}",
+                   json=True, host=cfg.remote)[0]["supports-auto-negotiation"]:
+        raise KsftSkipEx(f"Remote {cfg.remote_ifname} doesn't support link autoneg")
+
+def forced_link_settings(cfg):
+    """ Returns a string to pass to ethtool -s with speed/duplex corresponding
+        to the current settings.
+
+        Note that some devices don't return duplex info, so assume full duplex
+        in that case.
+    """
+    link = ethtool(f"{cfg.ifname}", json=True)[0]
+    if "speed" not in link:
+        return ""
+
+    return f"speed {link['speed']} duplex {link.get('duplex', 'Full').lower()}"
diff --git a/tools/testing/selftests/drivers/net/hw/pause.py b/tools/testing/selftests/drivers/net/hw/pause.py
index 5d7518f33e83..63c1f87b4d67 100755
--- a/tools/testing/selftests/drivers/net/hw/pause.py
+++ b/tools/testing/selftests/drivers/net/hw/pause.py
@@ -6,15 +6,15 @@ Driver-related behavior tests for Pause-based Flow Control.
 """
 
 import errno
-import json
-import os
-import time
 
 from lib.py import KsftFailEx, KsftNamedVariant, KsftSkipEx
 from lib.py import NetDrvEpEnv
-from lib.py import cmd, defer, ethtool, ip, wait_file
+from lib.py import cmd, defer, ethtool, ip
 from lib.py import ksft_disruptive, ksft_variants, ksft_run
 from lib.py import ksft_eq, ksft_exit, ksft_in, ksft_not_in, ksft_pr
+from lib.py import controllable_lp, ethtool_ret, forced_link_settings, onoff
+from lib.py import require_controllable_lp, require_link_autoneg
+from lib.py import wait_for_aneg, wait_for_link
 
 # Linkmodes to Pause params :
 # Pause bit is set if rx == 1
@@ -26,130 +26,11 @@ pauseparams_to_linkmodes = {
         1: {"rx": 1, "tx": 1, "linkmodes": ["Pause"]}},
 }
 
-def onoff(val):
-    """ Convert a bool to on/off """
-    return "on" if val else "off"
-
 pauseparams_variants = [
     KsftNamedVariant(f"RX {onoff(p['rx'])} TX {onoff(p['tx'])}", p)
     for by_tx in pauseparams_to_linkmodes.values() for p in by_tx.values()
 ]
 
-_strerrors = {os.strerror(e): e for e in errno.errorcode}
-
-def ethtool_ret(command, is_get=True, host=None):
-    """ Execute an ethtool command, returns the return code and JSON content
-
-    :param command: the ethtool arguments
-    :param is_get: Is the command a get or a set. Get commands return the loaded
-                   JSON attributes
-    :param host: The host on which to run the command on. None means local host.
-    """
-    json_flag = "--json" if is_get else ""
-    cmd_res = cmd(f"ethtool {json_flag} {command}", host=host, fail=False)
-
-    if cmd_res.ret != 0:
-        # ethtool returns 1 upon error, not the netlink errcode. Try to get it
-        # by parsing the stderr output, which looks like :
-        # "netlink error: Operation not supported"
-        for line in cmd_res.stderr.splitlines():
-            err = _strerrors.get(line.rsplit(": ", 1)[-1].strip())
-            if err:
-                return err, None
-        return cmd_res.ret, None
-
-    # Not a get operation, we don't have any JSON output to parse
-    if not is_get:
-        return 0, None
-
-    return 0, json.loads(cmd_res.stdout)[0]
-
-def wait_for_link(cfg, timeout=15):
-    """ Wait for the link to come up """
-
-    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
-              lambda x: x.strip() == "1", deadline=timeout)
-
-def wait_for_aneg(cfg, link_drop=False, timeout=15):
-    """ Wait for a renegotiation to complete
-
-    :param link_drop: Set to true if the link HAS to flap.
-    """
-    try:
-        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
-                  lambda x: x.strip() == "0",
-                  deadline=timeout if link_drop else 2)
-    except TimeoutError:
-        if link_drop:
-            raise
-
-    wait_for_link(cfg, timeout)
-
-def controllable_lp(cfg):
-    """ Whether the remote interface is the link partner of the local one.
-
-    For low level ethtool tests, we need to have the remote directly connected
-    to the local host (i.e. not through a switch).
-
-    This is tested by taking triggering a link renegotiation and checking the
-    carrier_changes counter on the partner.
-
-    :returns: True if the remote is our link partner
-    """
-    controllable = getattr(cfg, "lp_controllable", None)
-    if controllable is not None:
-        return controllable
-
-    carrier_changes_cmd = f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes"
-    before = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
-
-    ret, _ = ethtool_ret(f"-r {cfg.ifname}", is_get=False)
-    if ret != 0:
-        raise KsftSkipEx(f"ethtool -r {cfg.ifname} failed: {errno.errorcode.get(ret, ret)}")
-
-    wait_for_aneg(cfg, link_drop=True)
-
-    link_changed = False
-    end = time.monotonic() + 5
-    while not link_changed and time.monotonic() < end:
-        time.sleep(0.1)
-        after = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
-        link_changed = after > before
-
-    cfg.lp_controllable = link_changed
-    return cfg.lp_controllable
-
-def require_controllable_lp(cfg):
-    """ Skip if the remote isn't directly controllable, e.g. accessed through
-        a switch
-    """
-    if not controllable_lp(cfg):
-        raise KsftSkipEx(f"{cfg.remote_ifname} is not directly connected to {cfg.ifname}")
-
-def require_link_autoneg(cfg):
-    """ Skip if local or remote device don't support link aneg """
-    # Does local device support link aneg
-    if not ethtool(f"{cfg.ifname}", json=True)[0]["supports-auto-negotiation"]:
-        raise KsftSkipEx(f"{cfg.ifname} doesn't support link autoneg")
-
-    # Does remote device support link aneg
-    if not ethtool(f"{cfg.remote_ifname}",
-                   json=True, host=cfg.remote)[0]["supports-auto-negotiation"]:
-        raise KsftSkipEx(f"Remote {cfg.remote_ifname} doesn't support link autoneg")
-
-def forced_link_settings(cfg):
-    """ Returns a string to pass to ethtool -s with speed/duplex corresponding
-        to the current settings.
-
-        Note that some devices don't return duplex info, so assume full duplex
-        in that case.
-    """
-    link = ethtool(f"{cfg.ifname}", json=True)[0]
-    if "speed" not in link:
-        return ""
-
-    return f"speed {link['speed']} duplex {link.get('duplex', 'Full').lower()}"
-
 def _ethtool_pause_use_to_linkmodes(use):
     """ Convert the ethtool output for pause modes into pause linkmodes """
     if use == "Symmetric":
-- 
2.56.1

